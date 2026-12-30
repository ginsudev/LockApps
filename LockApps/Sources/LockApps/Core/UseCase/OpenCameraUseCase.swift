//
//  OpenCameraUseCase.swift
//  LockApps
//

import LockAppsC

/// Scrolls the lock screen to Apple's camera page, which doesn't need a passcode.
struct OpenCameraUseCase {
    func callAsFunction() {
        CoverSheetResolver.resolve()?.activateCameraView(animated: true, sendingActions: nil, completion: nil)
    }
}
