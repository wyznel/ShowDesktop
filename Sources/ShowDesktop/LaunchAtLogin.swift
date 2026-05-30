import ServiceManagement
import SwiftUI

@Observable
class LaunchAtLoginHandler {
  public var isEnabled: Bool = false {
    didSet {
      let systemEnabled = SMAppService.mainApp.status == .enabled
      guard isEnabled != systemEnabled else { return }

      do {
        if isEnabled {
          try SMAppService.mainApp.register()
        } else {
          try SMAppService.mainApp.unregister()
        }
      } catch {
        print("Failed to toggle Launch at Login: \(error.localizedDescription)")
        // Revert value if operation failed
        isEnabled = systemEnabled
      }
    }
  }

  init() {
    self.isEnabled = (SMAppService.mainApp.status == .enabled)
  }
}
