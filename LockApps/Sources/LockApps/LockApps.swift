//
//  LockApps.swift
//  LockApps
//

import Foundation

// MARK: - Tweak

@objc(LockAppsTweak)
@objcMembers
public final class LockAppsTweak: NSObject {

    public static func setup() {
        PreferenceManager.shared.loadSettings()
        guard PreferenceManager.shared.settings.isEnabled else { return }

        PageHooks.activate()
        if #available(iOS 18.0, *) {
            observeOpenAction()
        } else {
            QuickActionButtonHooks.activate()
        }
    }

    /// From iOS 18, the button is LockAppsAction's, which the user adds themselves. It's a separate bundle that
    /// can't call into the tweak, so it posts this instead.
    private static func observeOpenAction() {
        NotificationCenter.default.addObserver(
            forName: Notification.Name("com.ginsu.lockapps.open"), object: nil, queue: .main
        ) { _ in
            OpenAppsPageUseCase()()
        }
    }
}
