// Microsoft Store updates from inside the app (D8 in docs/UPDATE-PROMPTS-PLAN.md): the
// `casama/msstore` channel, answered with Windows' own Store API (StoreContext). Only the Store
// build (CASAMA_DISTRIBUTION=msstore, an MSIX from the Store) has updates to find; anywhere else
// every call answers with an error code instead of failing.
//
// Methods (no arguments):
//   checkUpdates   -> {"available": bool, "count": int, "mandatory": bool, "error"?: string}
//   installUpdates -> {"result": "completed" | "canceled" | "failed" | "none", "error"?: string}
// "error" is "not_packaged" (not running from an MSIX), "canceled", a StorePackageUpdateState
// name ("other_error", "low_battery", "wifi_required", ...) or an HRESULT ("0x80070490").
#ifndef CASAMA_WINDOWS_MSSTORE_H_
#define CASAMA_WINDOWS_MSSTORE_H_

#include <windows.h>

namespace flutter {
class BinaryMessenger;
}

// Registers the channel. [top_level] is the app's window: the Store's dialogs belong to it, and the
// Store's answers are posted to it (see CasamaMsStoreTopLevelMessage).
void CasamaMsStoreAttach(flutter::BinaryMessenger* messenger, HWND top_level);

// Answers what's still waiting with an error and frees everything (the app is closing).
void CasamaMsStoreDetach();

// Every message the app's window gets, before Flutter. Returns true for the channel's own message
// (the window procedure then returns 0).
bool CasamaMsStoreTopLevelMessage(HWND hwnd, UINT message, WPARAM wparam, LPARAM lparam);

#endif  // CASAMA_WINDOWS_MSSTORE_H_
