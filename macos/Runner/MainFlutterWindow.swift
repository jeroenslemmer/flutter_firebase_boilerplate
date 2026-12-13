import Cocoa
import FlutterMacOS

// Both Xcode and Flutter builds use the same sandbox and Firestore database.
enum AppInstance {
  static func acquireLock(at url: URL) throws -> FileHandle? {
    let fd = open(url.path, O_CREAT | O_RDWR | O_EXLOCK | O_NONBLOCK | O_CLOEXEC, 0o600)
    if fd >= 0 { return FileHandle(fileDescriptor: fd, closeOnDealloc: true) }
    let code = errno
    if code == EWOULDBLOCK { return nil }
    throw NSError(domain: NSPOSIXErrorDomain, code: Int(code))
  }
}

class MainFlutterWindow: NSWindow {
  // Keep the descriptor open until process exit. Never unlink the shared lock file.
  private static var instanceLock: FileHandle?

  private func claimInstance() throws {
    guard MainFlutterWindow.instanceLock == nil,
          let id = Bundle.main.bundleIdentifier else { return }
    let directory = try FileManager.default.url(
      for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
    let lock = try AppInstance.acquireLock(at: directory.appendingPathComponent(id + ".lock"))
    let current = ProcessInfo.processInfo.processIdentifier
    let other = NSRunningApplication.runningApplications(withBundleIdentifier: id)
      .first { $0.processIdentifier != current && !$0.isTerminated && $0.isFinishedLaunching }

    // Also recognize an older build that started before the lock was introduced.
    if lock == nil || other != nil {
      other?.activate(options: [.activateAllWindows])
      exit(EXIT_SUCCESS)
    }
    MainFlutterWindow.instanceLock = lock
  }

  override func awakeFromNib() {
    do {
      try claimInstance()
    } catch {
      NSAlert(error: error).runModal()
      exit(EXIT_FAILURE)
    }

    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
