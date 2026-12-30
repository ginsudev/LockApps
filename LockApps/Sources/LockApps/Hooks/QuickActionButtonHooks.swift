//
//  QuickActionButtonHooks.swift
//  LockApps
//

import CydiaSubstrate
import LockAppsC
import Shook
import UIKit

private extension CSQuickActionsButton {
    var isCamera: Bool { type == 0 }
}

/// Replaces the camera button, before iOS 18.
@HookGroup
final class QuickActionButtonHooks {

    @ClassHook("CSQuickActionsButton", type: CSQuickActionsButton.self)
    final class CSQuickActionsButton_Hook {

        @Hook("_imageWithName:")
        func image(_ name: NSString?) -> UIImage? {
            let image = orig.image(name)
            guard target.isCamera, let image else { return image }
            return UIImage(systemName: "square.grid.2x2.fill", withConfiguration: UIImage.SymbolConfiguration(pointSize: image.size.height))?
                .withRenderingMode(.alwaysTemplate)
        }
    }

    @ClassHook("CSQuickActionsViewController", type: CSQuickActionsViewController.self)
    final class CSQuickActionsViewController_Hook {

        @Hook("touchBeganForButton:")
        func touchBegan(_ button: CSQuickActionsButton) {
            // The original only warms up the camera.
            guard !button.isCamera else { return }
            orig.touchBegan(button)
        }

        @Hook("touchEndedForButton:")
        func touchEnded(_ button: CSQuickActionsButton) {
            guard !button.isCamera else { return }
            orig.touchEnded(button)
        }

        @Hook("fireActionForButton:")
        func fireAction(_ button: CSQuickActionsButton) {
            guard button.isCamera else {
                orig.fireAction(button)
                return
            }
            OpenAppsPageUseCase()()
        }
    }
}
