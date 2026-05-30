import ApplicationServices
import Cocoa
import CoreGraphics

@MainActor
class WindowMinimisingHandler {
  static let shared = WindowMinimisingHandler()
  private var isDesktopShowing: Bool = false
  private var minimisedWindows: [AXUIElement] = []

  public func handleHotKey() {
    isDesktopShowing.toggle()
    if isDesktopShowing {
      showDesktop()
    } else {
      restoreWindows()
    }
  }

  public func showDesktop() {
    minimisedWindows.removeAll()

    let ownPID = NSRunningApplication.current.processIdentifier
    let apps = NSWorkspace.shared.runningApplications.filter { $0.activationPolicy == .regular }

    for app in apps {
      guard app.processIdentifier != ownPID else { continue }

      let appElement = AXUIElementCreateApplication(app.processIdentifier)
      var windowsValue: AnyObject?
      let result = AXUIElementCopyAttributeValue(
        appElement, kAXWindowsAttribute as CFString, &windowsValue)

      guard result == .success, let windowList = windowsValue as? [AXUIElement] else {
        continue
      }

      for windowElement in windowList {
        var isMinimizedValue: AnyObject?
        _ = AXUIElementCopyAttributeValue(
          windowElement, kAXMinimizedAttribute as CFString, &isMinimizedValue)

        let isAlreadyMinimized = (isMinimizedValue as? NSNumber)?.boolValue ?? false

        if !isAlreadyMinimized {
          let status = AXUIElementSetAttributeValue(
            windowElement, kAXMinimizedAttribute as CFString, kCFBooleanTrue!)
          if status == .success {
            minimisedWindows.append(windowElement)
          }
        }
      }
    }
  }

  public func restoreWindows() {
    isDesktopShowing = false
    for windowElement in minimisedWindows {
      _ = AXUIElementSetAttributeValue(
        windowElement, kAXMinimizedAttribute as CFString, kCFBooleanFalse!)
    }
    minimisedWindows.removeAll()
  }
}
