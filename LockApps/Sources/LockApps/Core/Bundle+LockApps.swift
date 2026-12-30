//
//  Bundle+LockApps.swift
//  LockApps
//

import Foundation
import GSCore

extension Bundle {
    static let lockApps = Bundle(path: "/Library/Application Support/LockApps/LockApps.bundle".rootify) ?? .main
}
