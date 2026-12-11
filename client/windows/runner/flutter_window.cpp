#include "flutter_window.h"

#include <commctrl.h>
#include <oleacc.h>
#include <uiautomation.h>
#include <wrl/client.h>

#include <optional>

#include "flutter/generated_plugin_registrant.h"
#include "msstore.h"

#ifdef CASAMA_APP_BROWSER
#include "app_browser.h"
#endif

namespace {

constexpr UINT_PTR kUiaBridgeSubclassId = 1;

// Turns Flutter's accessibility tree on for the life of the app, so UI Automation clients that
// aren't screen readers (Inspect, test tools, voice control) see the app's buttons and text
// instead of one empty "FLUTTERVIEW" pane.
//
// The Windows embedder creates its accessibility bridge, and passes semantics on to it, only once
// the view window has answered a WM_GETOBJECT for OBJID_CLIENT or UiaRootObjectId
// (FlutterWindow::OnGetObject in the engine). Until then every semantics update from Dart is
// dropped, and the framework never sends its whole tree again. Asking once here, right after the
// view exists and before Dart has drawn anything, makes the bridge exist from the first frame.
// The bridge is still empty at this point, so the engine hands back no COM object to release.
void EnableAccessibilityTree(HWND view) {
  if (view != nullptr) {
    ::SendMessage(view, WM_GETOBJECT, 0, static_cast<LPARAM>(OBJID_CLIENT));
  }
}

// Bridges native UI Automation requests (WM_GETOBJECT with UiaRootObjectId) on the FLUTTERVIEW
// child window to the engine's existing AXFragmentRootPlatformNodeWin provider.
//
// Stock Flutter Windows engine builds compile out the UiaRootObjectId branch in
// FlutterWindow::OnGetObject behind #ifdef FLUTTER_ENGINE_USE_UIA and return 0, even though
// AXFragmentRootPlatformNodeWin and AXPlatformNodeWin already implement IRawElementProviderSimple
// and IRawElementProviderFragmentRoot. Managed .NET System.Windows.Automation clients (e.g.
// PowerShell scripts) query UiaRootObjectId and do not traverse the MSAA fallback, so they saw
// only a bare FLUTTERVIEW pane with 0 buttons and no names.
LRESULT CALLBACK UiaBridgeSubclassProc(HWND hwnd,
                                       UINT message,
                                       WPARAM wparam,
                                       LPARAM lparam,
                                       UINT_PTR subclass_id,
                                       DWORD_PTR /*ref_data*/) {
  if (message == WM_NCDESTROY) {
    ::RemoveWindowSubclass(hwnd, UiaBridgeSubclassProc, subclass_id);
    return ::DefSubclassProc(hwnd, message, wparam, lparam);
  }

  if (message == WM_GETOBJECT) {
    // Only the lower 32 bits of lparam are valid when checking the object id
    // (matches FlutterWindow::OnGetObject in the Windows embedder).
    const DWORD obj_id = static_cast<DWORD>(static_cast<DWORD_PTR>(lparam));
    if (obj_id == static_cast<DWORD>(UiaRootObjectId)) {
      // Let Flutter handle it first: if a future engine enables FLUTTER_ENGINE_USE_UIA natively,
      // it returns a non-zero provider handle and we pass it straight through.
      const LRESULT native_result =
          ::DefSubclassProc(hwnd, message, wparam, lparam);
      if (native_result != 0) {
        return native_result;
      }

      // Ask the engine's own WndProc for OBJID_CLIENT to obtain the AXFragmentRootPlatformNodeWin
      // COM object via LresultFromObject, unpack IRawElementProviderSimple, and hand it to UIA.
      const LRESULT msaa_result = ::DefSubclassProc(
          hwnd, WM_GETOBJECT, 0, static_cast<LPARAM>(OBJID_CLIENT));
      if (msaa_result > 0) {
        // The engine marshals the root with LresultFromObject(IID_IAccessible, ...), so unmarshal
        // that same interface, then QueryInterface for the UIA provider the node also implements.
        Microsoft::WRL::ComPtr<IAccessible> accessible;
        Microsoft::WRL::ComPtr<IRawElementProviderSimple> root;
        const HRESULT hr = ::ObjectFromLresult(
            msaa_result, IID_IAccessible, 0,
            reinterpret_cast<void**>(accessible.GetAddressOf()));
        if (SUCCEEDED(hr) && accessible &&
            SUCCEEDED(accessible.As(&root)) && root) {
          return ::UiaReturnRawElementProvider(hwnd, wparam, lparam,
                                               root.Get());
        }
      }
      return 0;
    }
  }

  return ::DefSubclassProc(hwnd, message, wparam, lparam);
}

void InstallUiaBridge(HWND view) {
  if (view != nullptr) {
    ::SetWindowSubclass(view, UiaBridgeSubclassProc, kUiaBridgeSubclassId, 0);
  }
}

void RemoveUiaBridge(HWND view) {
  if (view != nullptr) {
    ::RemoveWindowSubclass(view, UiaBridgeSubclassProc, kUiaBridgeSubclassId);
  }
}

}  // namespace

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  SetChildContent(flutter_controller_->view()->GetNativeWindow());
  InstallUiaBridge(flutter_controller_->view()->GetNativeWindow());
  EnableAccessibilityTree(flutter_controller_->view()->GetNativeWindow());
  // Microsoft Store updates from inside the app (D8, docs/UPDATE-PROMPTS-PLAN.md).
  CasamaMsStoreAttach(flutter_controller_->engine()->messenger(), GetHandle());
#ifdef CASAMA_APP_BROWSER
  // The in-app browser (docs/WINDOWS-BROWSER-PLAN.md): a WebView2 child window over the view.
  CasamaAppBrowserAttach(flutter_controller_->engine()->messenger(), GetHandle(),
                         flutter_controller_->view()->GetNativeWindow());
#endif

  flutter_controller_->engine()->SetNextFrameCallback([&]() {
    this->Show();
  });

  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::OnDestroy() {
  CasamaMsStoreDetach();
#ifdef CASAMA_APP_BROWSER
  CasamaAppBrowserDetach();
#endif
  if (flutter_controller_) {
    if (flutter_controller_->view()) {
      RemoveUiaBridge(flutter_controller_->view()->GetNativeWindow());
    }
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  // A Store operation finished (posted from the thread pool, msstore.cpp).
  if (CasamaMsStoreTopLevelMessage(hwnd, message, wparam, lparam)) {
    return 0;
  }
#ifdef CASAMA_APP_BROWSER
  // Minimize, hide and show park or bring back the page (it isn't part of Flutter's view).
  CasamaAppBrowserTopLevelMessage(hwnd, message, wparam, lparam);
#endif
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
