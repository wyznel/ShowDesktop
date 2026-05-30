import Cocoa
import ApplicationServices

struct AccessibilityHandler {
    /// Checks if the application currently has accessibility permissions.
    /// - Parameter prompt: If true, macOS will prompt the user to enable accessibility permissions.
    static func checkPermission(prompt: Bool) -> Bool {
        let options = ["AXTrustedCheckOptionPrompt" as CFString: prompt] as CFDictionary
        return AXIsProcessTrustedWithOptions(options)
    }
    
    static func openSettings() {
        if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
            NSWorkspace.shared.open(url)
        }
    }
}
