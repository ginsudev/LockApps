//
//  AppsPageViewController.swift
//  LockApps
//

import GSCore
import LockAppsC
import UIKit

/// The lock screen page with the user's apps.
@objc(LAAppsPageViewController)
final class AppsPageViewController: CSPageViewController {
    static let role = "com.ginsu.lockapps"

    /// The same as the camera page uses.
    private static let componentPriority = 10
    /// Today View's restricted capability, whose value changed in iOS 17.
    private static var todayView: UInt {
        if #available(iOS 17.0, *) { return 0x40 }
        return 0x20
    }

    private let gridView = AppsGridView()
    private let emptyNoticeView = EmptyNoticeView()
    private let cameraButton = PillButton(title: Copy.openCamera, symbolName: "camera") {
        OpenCameraUseCase()()
    }

    override var pageRole: String { Self.role }

    override func viewDidLoad() {
        super.viewDidLoad()

        // The wallpaper is already behind the page, so there's no need for a copy of it.
        let blurView = UIVisualEffectView(effect: UIBlurEffect(style: .dark))
        for subview in [blurView, gridView, emptyNoticeView, cameraButton] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }

        // AndroBar's buttons are along the bottom.
        let bottomSpacing: CGFloat = AndroBar().isInstalledAndEnabled ? 60 : 25
        NSLayoutConstraint.activate([
            blurView.topAnchor.constraint(equalTo: view.topAnchor),
            blurView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            blurView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            blurView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            gridView.topAnchor.constraint(equalTo: view.topAnchor),
            gridView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            gridView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            gridView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            emptyNoticeView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyNoticeView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyNoticeView.widthAnchor.constraint(equalTo: view.widthAnchor, constant: -50),

            cameraButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cameraButton.bottomAnchor.constraint(
                equalTo: view.bottomAnchor, constant: -bottomSpacing),
        ])
    }

    override func willTransition(toVisible isVisible: Bool) {
        super.willTransition(toVisible: isVisible)
        guard isVisible else { return }
        // Apps can be installed or removed at any time, and the camera restricted.
        gridView.apps = FavouriteAppsResolver.resolve()
        emptyNoticeView.isHidden = !gridView.apps.isEmpty
        cameraButton.isHidden =
            (coverSheetViewController?._indexOfCameraPage() ?? UInt(NSNotFound)) == UInt(NSNotFound)
    }

    override func didTransition(toVisible isVisible: Bool) {
        super.didTransition(toVisible: isVisible)
        guard !isVisible else { return }
        gridView.scrollToTop()
    }

    override func aggregateBehavior(_ behavior: CSBehavior) {
        super.aggregateBehavior(behavior)
        // Otherwise swiping right opens Today View instead of the main page. The camera page does the same.
        behavior.addRestrictedCapabilities(Self.todayView)
    }

    override func aggregateAppearance(_ appearance: CSAppearance) {
        super.aggregateAppearance(appearance)
        let hiddenComponents: [CSComponent] = [
            .dateView(),
            .proudLock(),
            .quickActions(),
            .controlCenterGrabber(),
            .footerCallToActionLabel(),
            .footerStatusLabel(),
        ]
        for component in hiddenComponents {
            appearance.add(component.priority(Self.componentPriority).hidden(true))
        }
        // This keeps the home indicator, but not the hint that would cover the camera button.
        appearance.add(CSComponent.homeAffordance().priority(Self.componentPriority).flag(1))
    }
}
