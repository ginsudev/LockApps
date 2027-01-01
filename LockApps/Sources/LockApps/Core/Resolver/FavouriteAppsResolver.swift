//
//  FavouriteAppsResolver.swift
//  LockApps
//

import GSCore
import LockAppsC
import UIKit

struct FavouriteApp {
    let identifier: String
    let name: String
    let icon: UIImage?
}

/// Finds the apps that the user chose, skipping any that have since been uninstalled.
enum FavouriteAppsResolver {
    static func resolve() -> [FavouriteApp] {
        let controller = SBApplicationController.sharedInstance()
        return PreferenceManager.shared.settings.selectedApps.compactMap { identifier in
            guard let app = controller?.application(withBundleIdentifier: identifier) else {
                return nil
            }
            return .init(
                identifier: identifier,
                name: app.displayName ?? identifier,
                icon: .icon(bundleIdentifier: identifier)
            )
        }
    }
}
