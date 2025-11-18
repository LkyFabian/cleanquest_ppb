import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }
<<<<<<< HEAD
=======

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }
>>>>>>> b0b45efa174f64d7db133cf3d904b0e9850eb650
}
