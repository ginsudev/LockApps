//
//  CoverSheetResolver.swift
//  LockApps
//

import LockAppsC

/// Finds the view controller that owns the lock screen's pages.
enum CoverSheetResolver {
    static func resolve() -> CSCoverSheetViewController? {
        SBLockScreenManager.sharedInstance()?.coverSheetViewController
    }
}
