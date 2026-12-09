// Casama's lid helper (D-675, docs/KEEP-AWAKE-PLAN.md §4): a launchd daemon the app registers with
// SMAppService once the person picks "Lid closed". macOS sleeps on lid close whatever power
// assertions say; only `pmset -a disablesleep 1` (root) stops that. This helper turns it on while
// all of these hold, and off the moment one doesn't:
//
//   - the logged-in person's Casama app writes its heartbeat file (older than 90 s: the app quit,
//     crashed or let go),
//   - the Mac is on mains power (a laptop unplugged in a bag must sleep),
//   - the Mac isn't hot (thermal state serious or critical).
//
// It does nothing else, takes no input but that file's age, and sets sleep back on when it starts,
// when it is stopped (the person picked another choice, or removed it in Login Items) and on exit.
// Built and signed by scripts/macos-awake-helper.sh; not in the Mac App Store build.

import Foundation
import IOKit.ps
import SystemConfiguration

let beatMaxAge: TimeInterval = 90
let checkEvery: TimeInterval = 10

/// The app this helper sits in (…/Casama.app/Contents/MacOS/CasamaAwakeHelper), for its bundle id:
/// the heartbeat lives in that app's Application Support folder.
func appBundleId() -> String {
  let exe = URL(fileURLWithPath: CommandLine.arguments[0]).resolvingSymlinksInPath()
  let info = exe.deletingLastPathComponent().deletingLastPathComponent().appendingPathComponent("Info.plist")
  if let d = NSDictionary(contentsOf: info), let id = d["CFBundleIdentifier"] as? String { return id }
  return "ai.casama.app"
}

/// The person at the screen, or nil at the login window.
func consoleHome() -> String? {
  var uid: uid_t = 0
  guard let name = SCDynamicStoreCopyConsoleUser(nil, &uid, nil) as String?, name != "loginwindow", uid != 0 else { return nil }
  guard let pw = getpwuid(uid), let dir = pw.pointee.pw_dir else { return nil }
  return String(cString: dir)
}

func heartbeatFresh(_ bundleId: String) -> Bool {
  guard let home = consoleHome() else { return false }
  let path = "\(home)/Library/Application Support/\(bundleId)/stay-awake-lid"
  var st = stat()
  // lstat: a symlink planted in its place is never followed.
  guard lstat(path, &st) == 0, (st.st_mode & S_IFMT) == S_IFREG else { return false }
  let modified = Date(timeIntervalSince1970: TimeInterval(st.st_mtimespec.tv_sec))
  let age = Date().timeIntervalSince(modified)
  return age >= -60 && age < beatMaxAge
}

func onMains() -> Bool {
  guard let info = IOPSCopyPowerSourcesInfo()?.takeRetainedValue() else { return true }
  guard let type = IOPSGetProvidingPowerSourceType(info)?.takeUnretainedValue() as String? else { return true }
  return type == kIOPMACPowerKey
}

func cool() -> Bool {
  switch ProcessInfo.processInfo.thermalState {
  case .serious, .critical: return false
  default: return true
  }
}

var sleepDisabled: Bool?

func setSleepDisabled(_ on: Bool) {
  if sleepDisabled == on { return }
  let p = Process()
  p.executableURL = URL(fileURLWithPath: "/usr/bin/pmset")
  p.arguments = ["-a", "disablesleep", on ? "1" : "0"]
  do {
    try p.run()
    p.waitUntilExit()
    if p.terminationStatus == 0 { sleepDisabled = on }
  } catch {
    sleepDisabled = nil
  }
}

let bundleId = appBundleId()
// Whatever a previous run left: sleep on until the app asks again.
setSleepDisabled(false)

for sig in [SIGTERM, SIGINT, SIGHUP] {
  signal(sig, SIG_IGN)
  let source = DispatchSource.makeSignalSource(signal: sig, queue: .main)
  source.setEventHandler {
    sleepDisabled = nil
    setSleepDisabled(false)
    exit(0)
  }
  source.resume()
  // Kept alive for the life of the process.
  _ = Unmanaged.passRetained(source)
}
atexit {
  sleepDisabled = nil
  setSleepDisabled(false)
}

let timer = DispatchSource.makeTimerSource(queue: .main)
timer.schedule(deadline: .now(), repeating: checkEvery)
timer.setEventHandler {
  setSleepDisabled(heartbeatFresh(bundleId) && onMains() && cool())
}
timer.resume()
dispatchMain()
