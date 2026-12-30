//
//  Bundle+LockApps.swift
//  LockAppsPrefs
//

import Foundation
import GSCore

extension Bundle {
    static var lockApps: Bundle {
        Bundle(path: "/Library/PreferenceBundles/LockAppsPrefs.bundle/".rootify)!
    }
}
