//
//  OpenAppUseCase.swift
//  LockApps
//

import GSCore

/// Opens an app. iOS asks for the passcode first if it needs to, and forgets the app if the user cancels.
struct OpenAppUseCase {
    func callAsFunction(_ identifier: String) {
        ApplicationService().open(app: .custom(identifier))
    }
}
