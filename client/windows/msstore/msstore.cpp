// Microsoft Store updates (D8, docs/UPDATE-PROMPTS-PLAN.md). See msstore.h.
//
// Threading: every Store call starts on the platform thread (the window's thread, an STA) and never
// blocks it: no .get(), no co_await. Each operation's Completed handler runs on a thread-pool
// thread; it only queues the finished operation (WinRT async operations are agile) and wakes the
// app's window, and the platform thread reads its results and answers Dart. The queue, not the
// message, owns each finished operation: a wake message lost with a closing window loses nothing,
// and detaching frees whatever is still queued and drops answers that come later. The Store's own dialog
// (RequestDownloadAndInstallStorePackageUpdatesAsync) is started on the platform thread, after
// IInitializeWithWindow has tied the StoreContext to the app's window, as desktop apps must.
//
// Errors: C++/WinRT throws winrt::hresult_error. Every call is wrapped, so nothing escapes into
// Flutter or the window procedure; Dart always gets a map back.

#include "msstore.h"

// Before the C++/WinRT headers: classic COM interop (try_as<IInitializeWithWindow>) needs IUnknown.
#include <unknwn.h>
#include <appmodel.h>
#include <shobjidl.h>

#include <winrt/base.h>
#include <winrt/Windows.Foundation.h>
#include <winrt/Windows.Foundation.Collections.h>
#include <winrt/Windows.Services.Store.h>

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <flutter/standard_method_codec.h>

#include <cstdint>
#include <cstdio>
#include <deque>
#include <map>
#include <memory>
#include <mutex>
#include <new>
#include <string>
#include <utility>

namespace {

namespace store = winrt::Windows::Services::Store;
using flutter::EncodableMap;
using flutter::EncodableValue;
using winrt::Windows::Foundation::AsyncStatus;
using winrt::Windows::Foundation::IAsyncOperation;
using winrt::Windows::Foundation::IAsyncOperationWithProgress;
using winrt::Windows::Foundation::Collections::IVectorView;

using Result = flutter::MethodResult<EncodableValue>;
using LookupOp = IAsyncOperation<IVectorView<store::StorePackageUpdate>>;
using InstallOp =
    IAsyncOperationWithProgress<store::StorePackageUpdateResult, store::StorePackageUpdateStatus>;

constexpr char kChannelName[] = "casama/msstore";
// Posted to the app's window when a Store operation has finished and waits in the queue (the app
// browser uses WM_APP + 41 and 42 on its own window).
constexpr UINT kDoneMessage = WM_APP + 51;

enum class Step { kCheck, kInstallLookup, kInstall };

// A finished Store operation, posted from the thread pool to the platform thread.
struct Done {
  int id = 0;
  Step step = Step::kCheck;
  AsyncStatus status = AsyncStatus::Started;
  LookupOp lookup{nullptr};
  InstallOp install{nullptr};
};

struct State {
  HWND top = nullptr;
  std::unique_ptr<flutter::MethodChannel<EncodableValue>> channel;
  store::StoreContext context{nullptr};
  int next_id = 1;
  // Calls waiting for the Store, by id. Only touched on the platform thread.
  std::map<int, std::unique_ptr<Result>> pending;
};

State* g = nullptr;

// Finished operations waiting for the platform thread, and where to wake it. Touched from the
// thread pool too, so only under done_mutex. Not part of State: a Completed handler may run after
// detach, and these outlive it.
std::mutex done_mutex;
std::deque<std::unique_ptr<Done>> done_queue;
HWND done_window = nullptr;  // nullptr while detached: finished operations are dropped

std::string HexCode(int32_t hr) {
  char buf[16] = {};
  std::snprintf(buf, sizeof(buf), "0x%08X", static_cast<unsigned int>(hr));
  return buf;
}

// Whether this process runs from an MSIX package. Without one there is no Store identity, and the
// Store API has nothing to say (or fails).
bool IsPackaged() {
  UINT32 length = 0;
  return GetCurrentPackageFullName(&length, nullptr) != APPMODEL_ERROR_NO_PACKAGE;
}

EncodableValue CheckReply(bool available, int32_t count, bool mandatory,
                          const std::string& error) {
  EncodableMap map{
      {EncodableValue(std::string("available")), EncodableValue(available)},
      {EncodableValue(std::string("count")), EncodableValue(count)},
      {EncodableValue(std::string("mandatory")), EncodableValue(mandatory)},
  };
  if (!error.empty()) {
    map[EncodableValue(std::string("error"))] = EncodableValue(error);
  }
  return EncodableValue(map);
}

EncodableValue InstallReply(const std::string& result, const std::string& error) {
  EncodableMap map{{EncodableValue(std::string("result")), EncodableValue(result)}};
  if (!error.empty()) {
    map[EncodableValue(std::string("error"))] = EncodableValue(error);
  }
  return EncodableValue(map);
}

// The failure answer for the call's kind ("canceled" stays a result of its own for installs).
EncodableValue FailureReply(Step step, const std::string& error) {
  if (step == Step::kCheck) return CheckReply(false, 0, false, error);
  if (error == "canceled") return InstallReply("canceled", "");
  return InstallReply("failed", error);
}

// Answers the waiting call [id] once; later answers for it are dropped.
void Answer(int id, const EncodableValue& value) {
  if (!g) return;
  auto it = g->pending.find(id);
  if (it == g->pending.end()) return;
  std::unique_ptr<Result> result = std::move(it->second);
  g->pending.erase(it);
  if (result) result->Success(value);
}

std::string StateName(store::StorePackageUpdateState state) {
  switch (state) {
    case store::StorePackageUpdateState::Pending:
      return "pending";
    case store::StorePackageUpdateState::Downloading:
      return "downloading";
    case store::StorePackageUpdateState::Deploying:
      return "deploying";
    case store::StorePackageUpdateState::Completed:
      return "completed";
    case store::StorePackageUpdateState::Canceled:
      return "canceled";
    case store::StorePackageUpdateState::ErrorLowBattery:
      return "low_battery";
    case store::StorePackageUpdateState::ErrorWiFiRecommended:
      return "wifi_recommended";
    case store::StorePackageUpdateState::ErrorWiFiRequired:
      return "wifi_required";
    case store::StorePackageUpdateState::OtherError:
    default:
      return "other_error";
  }
}

// The app's StoreContext, tied to the app's window once (the Store's dialogs need an owner in a
// desktop app). Platform thread only.
store::StoreContext Context() {
  if (!g->context) {
    store::StoreContext context = store::StoreContext::GetDefault();
    if (winrt::com_ptr<::IInitializeWithWindow> init =
            context.try_as<::IInitializeWithWindow>()) {
      init->Initialize(g->top);
    }
    g->context = context;
  }
  return g->context;
}

// Hands a finished operation to the platform thread. Runs on a thread-pool thread. While detached
// (the app is closing) the operation is just released.
void PostDone(std::unique_ptr<Done> done) {
  if (!done) return;
  HWND wake = nullptr;
  {
    std::lock_guard<std::mutex> lock(done_mutex);
    if (done_window) {
      done_queue.push_back(std::move(done));
      wake = done_window;
    }
  }
  // A lost wake message (the window just closed) leaves the operation queued until detach frees it.
  if (wake) PostMessageW(wake, kDoneMessage, 0, 0);
}

// Starts the Store's list of updates for this app. Throws winrt::hresult_error.
void StartLookup(int id, Step step) {
  LookupOp op = Context().GetAppAndOptionalStorePackageUpdatesAsync();
  op.Completed([id, step](LookupOp const& sender, AsyncStatus status) {
    try {
      std::unique_ptr<Done> done(new (std::nothrow) Done());
      if (!done) return;
      done->id = id;
      done->step = step;
      done->status = status;
      done->lookup = sender;
      PostDone(std::move(done));
    } catch (...) {
    }
  });
}

// Starts the Store's download-and-install dialog for [updates]. Throws winrt::hresult_error.
void StartInstall(int id, IVectorView<store::StorePackageUpdate> const& updates) {
  InstallOp op = Context().RequestDownloadAndInstallStorePackageUpdatesAsync(updates);
  op.Completed([id](InstallOp const& sender, AsyncStatus status) {
    try {
      std::unique_ptr<Done> done(new (std::nothrow) Done());
      if (!done) return;
      done->id = id;
      done->step = Step::kInstall;
      done->status = status;
      done->install = sender;
      PostDone(std::move(done));
    } catch (...) {
    }
  });
}

// The error code of an operation that didn't complete.
template <typename Op>
std::string OpError(Op const& op, AsyncStatus status) {
  if (status == AsyncStatus::Canceled) return "canceled";
  try {
    return HexCode(op.ErrorCode().value);
  } catch (...) {
    return "unknown";
  }
}

// On the platform thread: a Store operation has finished.
void OnDone(const Done& done) {
  if (!g || g->pending.find(done.id) == g->pending.end()) return;
  Step reply_step = done.step == Step::kCheck ? Step::kCheck : Step::kInstallLookup;
  try {
    if (done.step == Step::kInstall) {
      if (done.status != AsyncStatus::Completed) {
        Answer(done.id, FailureReply(reply_step, OpError(done.install, done.status)));
        return;
      }
      store::StorePackageUpdateResult result = done.install.GetResults();
      store::StorePackageUpdateState state = result.OverallState();
      if (state == store::StorePackageUpdateState::Completed) {
        Answer(done.id, InstallReply("completed", ""));
      } else if (state == store::StorePackageUpdateState::Canceled) {
        Answer(done.id, InstallReply("canceled", ""));
      } else {
        Answer(done.id, InstallReply("failed", StateName(state)));
      }
      return;
    }

    if (done.status != AsyncStatus::Completed) {
      Answer(done.id, FailureReply(reply_step, OpError(done.lookup, done.status)));
      return;
    }
    IVectorView<store::StorePackageUpdate> updates = done.lookup.GetResults();
    const uint32_t size = updates ? updates.Size() : 0;
    bool mandatory = false;
    for (uint32_t i = 0; i < size; ++i) {
      if (updates.GetAt(i).Mandatory()) mandatory = true;
    }
    if (done.step == Step::kCheck) {
      Answer(done.id, CheckReply(size > 0, static_cast<int32_t>(size), mandatory, ""));
      return;
    }
    if (size == 0) {
      Answer(done.id, InstallReply("none", ""));
      return;
    }
    StartInstall(done.id, updates);
  } catch (winrt::hresult_error const& e) {
    Answer(done.id, FailureReply(reply_step, HexCode(e.code().value)));
  } catch (...) {
    Answer(done.id, FailureReply(reply_step, "unknown"));
  }
}

void OnMethodCall(const flutter::MethodCall<EncodableValue>& call, std::unique_ptr<Result> result) {
  const std::string& method = call.method_name();
  Step step = Step::kCheck;
  if (method == "checkUpdates") {
    step = Step::kCheck;
  } else if (method == "installUpdates") {
    step = Step::kInstallLookup;
  } else {
    result->NotImplemented();
    return;
  }
  if (!IsPackaged()) {
    result->Success(FailureReply(step, "not_packaged"));
    return;
  }
  const int id = g->next_id++;
  g->pending[id] = std::move(result);
  try {
    StartLookup(id, step);
  } catch (winrt::hresult_error const& e) {
    Answer(id, FailureReply(step, HexCode(e.code().value)));
  } catch (...) {
    Answer(id, FailureReply(step, "unknown"));
  }
}

}  // namespace

void CasamaMsStoreAttach(flutter::BinaryMessenger* messenger, HWND top_level) {
  CasamaMsStoreDetach();
  g = new State();
  g->top = top_level;
  {
    std::lock_guard<std::mutex> lock(done_mutex);
    done_window = top_level;
  }
  g->channel = std::make_unique<flutter::MethodChannel<EncodableValue>>(
      messenger, kChannelName, &flutter::StandardMethodCodec::GetInstance());
  g->channel->SetMethodCallHandler(
      [](const flutter::MethodCall<EncodableValue>& call, std::unique_ptr<Result> result) {
        if (!g) {
          result->NotImplemented();
          return;
        }
        OnMethodCall(call, std::move(result));
      });
}

void CasamaMsStoreDetach() {
  if (!g) return;
  // Stop taking finished operations, and free the ones still queued (outside the lock: releasing a
  // WinRT operation may call into COM).
  std::deque<std::unique_ptr<Done>> dropped;
  {
    std::lock_guard<std::mutex> lock(done_mutex);
    done_window = nullptr;
    dropped.swap(done_queue);
  }
  try {
    dropped.clear();
  } catch (...) {
  }
  if (g->channel) g->channel->SetMethodCallHandler(nullptr);
  for (auto& entry : g->pending) {
    if (entry.second) entry.second->Error("closing", "The app is closing.");
  }
  g->pending.clear();
  try {
    g->context = nullptr;
  } catch (...) {
  }
  delete g;
  g = nullptr;
}

bool CasamaMsStoreTopLevelMessage(HWND, UINT message, WPARAM, LPARAM) {
  if (message != kDoneMessage) return false;
  // Everything queued so far: one wake message may stand for several operations, and a later one
  // then finds the queue empty.
  std::deque<std::unique_ptr<Done>> ready;
  {
    std::lock_guard<std::mutex> lock(done_mutex);
    ready.swap(done_queue);
  }
  for (std::unique_ptr<Done>& done : ready) {
    try {
      if (done) OnDone(*done);
    } catch (...) {
    }
    try {
      done.reset();
    } catch (...) {
    }
  }
  return true;
}
