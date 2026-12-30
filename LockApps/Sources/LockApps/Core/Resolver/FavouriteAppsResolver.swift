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
    let isInstalled: Bool
}

/// Finds the apps that the user chose, including any that have since been uninstalled.
enum FavouriteAppsResolver {
    static func resolve() -> [FavouriteApp] {
        let controller = SBApplicationController.sharedInstance()
        return PreferenceManager.shared.settings.selectedApps.map { identifier in
            guard let app = controller?.application(withBundleIdentifier: identifier) else {
                return .init(
                    identifier: identifier,
                    name: Copy.uninstalled,
                    icon: UIImage(systemName: "questionmark.square.fill"),
                    isInstalled: false
                )
            }
            return .init(
                identifier: identifier,
                name: app.displayName ?? identifier,
                icon: .icon(bundleIdentifier: identifier),
                isInstalled: true
            )
        }
    }
}
