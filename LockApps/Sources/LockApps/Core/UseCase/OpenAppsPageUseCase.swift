//
//  OpenAppsPageUseCase.swift
//  LockApps
//

import LockAppsC
import UIKit

/// Scrolls the lock screen to the apps, first pulling it down if it isn't showing.
struct OpenAppsPageUseCase {
    func callAsFunction() {
        dismissControlCenter()

        // The button can be in Control Center or on the Action Button, so the user may be anywhere.
        guard let presentation, !presentation.isPresented() else {
            activatePage()
            return
        }
        presentation.setCoverSheetPresented(true, animated: true) {
            activatePage()
        }
    }

    private var presentation: SBCoverSheetPresentationManager? {
        let manager: AnyObject = SBCoverSheetPresentationManager.self
        if manager.responds(to: NSSelectorFromString("sharedInstanceForMainDisplay")) {
            return SBCoverSheetPresentationManager.mainDisplayInstance()
        }
        guard manager.responds(to: NSSelectorFromString("sharedInstance")) else { return nil }
        return SBCoverSheetPresentationManager.sharedInstance()
    }

    private func dismissControlCenter() {
        for case let scene as UIWindowScene in UIApplication.shared.connectedScenes
        where scene.responds(to: NSSelectorFromString("controlCenterController")) {
            guard let controlCenter = scene.controlCenterController(), controlCenter.isPresented() else { continue }
            controlCenter.dismiss(animated: true)
        }
    }

    private func activatePage() {
        guard let coverSheet = CoverSheetResolver.resolve() else { return }
        let index = coverSheet._indexOfPageViewController(forRole: AppsPageViewController.role)
        guard index != NSNotFound else { return }
        coverSheet.activatePage(UInt(index), animated: true, withCompletion: nil)
    }
}
