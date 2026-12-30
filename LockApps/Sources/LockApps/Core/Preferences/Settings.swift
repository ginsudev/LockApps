//
//  Settings.swift
//  LockApps
//

import CoreGraphics
import Foundation

/// The keys match version 1's settings, so upgrading keeps them.
struct Settings {
    let isEnabled: Bool
    let selectedApps: [String]
    /// In portrait. Landscape fits twice as many.
    let appsPerRow: Int
    let verticalOffset: CGFloat

    init(withDictionary dict: [String: Any]) {
        func value<T>(_ key: String, _ defaultValue: T) -> T {
            dict[key] as? T ?? defaultValue
        }

        isEnabled = value("isEnabled", true)
        selectedApps = value("selectedApplications", [])
        appsPerRow = min(max(value("appsPerRow", 4), 1), 8)
        // Version 1 saved this as text.
        let savedText: String = value("verticalOffset", "")
        let offset: Double = value("verticalOffset", Double(savedText) ?? 70)
        verticalOffset = CGFloat(max(offset, 0))
    }
}
