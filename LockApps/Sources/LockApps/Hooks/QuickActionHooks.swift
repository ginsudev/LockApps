//
//  QuickActionHooks.swift
//  LockApps
//

import CydiaSubstrate
import LockAppsC
import Shook
import UIKit

/// Replaces the camera button, from iOS 18. If the user chose another control for that side, it's left alone.
@HookGroup
final class QuickActionHooks {

    @ClassHook("CSQuickActionsViewController", type: CSQuickActionsViewController.self)
    final class CSQuickActionsViewController_Hook {

        @Hook("_quickActionForConfiguration:")
        func quickAction(_ configuration: AnyObject?) -> AnyObject? {
            let action = orig.quickAction(configuration)
            guard #available(iOS 18.0, *),
                  let camera = action as? CSQuickAction,
                  camera is CSCameraQuickAction || camera is CSCameraSystemQuickAction
            else { return action }
            let appsAction = AppsQuickAction()
            appsAction.delegate = camera.delegate
            return appsAction
        }
    }
}
