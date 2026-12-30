//
//  OpenAppsPageUseCase.swift
//  LockApps
//

import Foundation
import LockAppsC

/// Scrolls the lock screen to the apps.
struct OpenAppsPageUseCase {
    func callAsFunction() {
        guard let coverSheet = CoverSheetResolver.resolve() else { return }
        let index = coverSheet._indexOfPageViewController(forRole: AppsPageViewController.role)
        guard index != NSNotFound else { return }
        coverSheet.activatePage(UInt(index), animated: true, withCompletion: nil)
    }
}
