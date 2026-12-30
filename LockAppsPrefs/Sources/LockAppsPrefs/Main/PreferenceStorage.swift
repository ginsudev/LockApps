//
//  PreferenceStorage.swift
//  LockAppsPrefs
//

import Comet
import Foundation
import GSCore

final class PreferenceStorage: ObservableObject {
    private static let registry: String = {
        let directory = "/var/mobile/Library/Preferences".rootify
        // Comet can't save if the directory is missing.
        try? FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        let path = directory + "/com.ginsu.lockapps.plist"
        convertVerticalOffset(at: path)
        return path
    }()

    // The keys match version 1's settings, so upgrading keeps them.
    @Published(key: "isEnabled", registry: registry) var isEnabled = true
    @Published(key: "selectedApplications", registry: registry) var selectedApps: [String] = []
    @Published(key: "appsPerRow", registry: registry) var appsPerRow = 4
    @Published(key: "verticalOffset", registry: registry) var verticalOffset = 70.0

    /// Version 1 saved the offset as text. Without this, Comet would replace it with the default.
    private static func convertVerticalOffset(at path: String) {
        let settings = URL(fileURLWithPath: path).plistDict()
        guard let text = settings["verticalOffset"] as? String else { return }
        try? Preferences.setValue(Double(text) ?? 70, key: "verticalOffset", registry: path)
    }
}
