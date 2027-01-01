import ActionSupportAPI
import Foundation

/// The name in `@objc` must match `ASPClass` in Info.plist.
/// Docs: https://github.com/ginsudev/ActionSupport/tree/main/docs
@objc(LockAppsActionAction)
final class LockAppsActionAction: NSObject, ASPAction {
    func perform() {
        // The tweak listens for this, in the same process.
        NotificationCenter.default.post(name: Notification.Name("com.ginsu.lockapps.open"), object: nil)
    }
}
