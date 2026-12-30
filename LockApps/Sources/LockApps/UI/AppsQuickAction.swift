//
//  AppsQuickAction.swift
//  LockApps
//

import LockAppsC

/// A quick action button that opens the apps, from iOS 18.
@available(iOS 18.0, *)
@objc(LAAppsQuickAction)
final class AppsQuickAction: CSQuickAction {
    override var symbolName: String? { "square.grid.2x2.fill" }
    override var selectedSymbolName: String? { symbolName }
    override var actionIdentifier: String? { "com.ginsu.lockapps" }
    override var statisticsIdentifier: String? { actionIdentifier }
    override var accessibilityIdentifier: String? { "lockapps-button" }

    override func fireAction() {
        OpenAppsPageUseCase()()
    }
}
