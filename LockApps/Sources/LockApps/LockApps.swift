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
            QuickActionHooks.activate()
        } else {
            QuickActionButtonHooks.activate()
        }
    }
}
