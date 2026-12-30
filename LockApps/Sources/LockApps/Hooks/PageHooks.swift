//
//  PageHooks.swift
//  LockApps
//

import CydiaSubstrate
import LockAppsC
import Shook
import UIKit

/// Adds the apps to the lock screen's pages.
@HookGroup
final class PageHooks {

    @ClassHook("CSCoverSheetViewController", type: CSCoverSheetViewController.self)
    final class CSCoverSheetViewController_Hook {

        @Hook("initWithPageViewControllers:mainPageContentViewController:context:")
        func initialise(_ pages: [CSPageViewController], _ mainPage: UIViewController, _ context: AnyObject?) -> CSCoverSheetViewController? {
            // iOS finds its own pages by role, so the camera page still works one swipe further along.
            var pages = pages
            let cameraIndex = pages.firstIndex {
                // Swift doesn't treat this as optional, so calling it on the other pages would crash.
                $0.responds(to: #selector(getter: CSPageViewController.pageRole))
                    && $0.pageRole == "CSPageViewControllerRoleCamera"
            }
            pages.insert(AppsPageViewController(), at: cameraIndex ?? pages.endIndex)
            return orig.initialise(pages, mainPage, context)
        }
    }
}
