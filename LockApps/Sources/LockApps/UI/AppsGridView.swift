//
//  AppsGridView.swift
//  LockApps
//

import UIKit

/// The user's apps, which fade out above the camera button.
final class AppsGridView: UIView {
    private static let itemSpacing: CGFloat = 10
    private static let lineSpacing: CGFloat = 20
    private static let bottomInset: CGFloat = 150
    private static let fadeHeight: CGFloat = 90

    private let layout = UICollectionViewFlowLayout()
    private lazy var collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
    private let fade = CAGradientLayer()

    var apps: [FavouriteApp] = [] {
        didSet { collectionView.reloadData() }
    }

    init() {
        super.init(frame: .zero)

        layout.minimumInteritemSpacing = Self.itemSpacing
        layout.minimumLineSpacing = Self.lineSpacing

        collectionView.backgroundColor = .clear
        collectionView.alwaysBounceVertical = true
        collectionView.contentInsetAdjustmentBehavior = .never
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(AppCell.self, forCellWithReuseIdentifier: AppCell.reuseIdentifier)
        addSubview(collectionView)

        fade.colors = [UIColor.black.cgColor, UIColor.clear.cgColor]
        layer.mask = fade
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func scrollToTop() {
        collectionView.contentOffset = .zero
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        updateLayout()
        collectionView.frame = bounds

        CATransaction.begin()
        CATransaction.setDisableActions(true)
        fade.frame = bounds
        fade.locations = [NSNumber(value: 1 - Self.fadeHeight / max(bounds.height, Self.fadeHeight)), 1]
        CATransaction.commit()
    }

    private func app(at indexPath: IndexPath) -> FavouriteApp {
        // Swift's own `item` doesn't link when building for iOS 15 with a newer SDK.
        apps[(indexPath as NSIndexPath).item]
    }

    private func updateLayout() {
        let settings = PreferenceManager.shared.settings
        let isLandscape = bounds.width > bounds.height
        let sideInset: CGFloat = isLandscape ? 50 : 20
        let appsPerRow = CGFloat(isLandscape ? settings.appsPerRow * 2 : settings.appsPerRow)

        let availableWidth = bounds.width - sideInset * 2 - Self.itemSpacing * (appsPerRow - 1)
        let width = max(floor(availableWidth / appsPerRow), 1)
        layout.itemSize = CGSize(width: width, height: AppCell.height(forWidth: width))
        layout.sectionInset = UIEdgeInsets(
            top: settings.verticalOffset,
            left: sideInset,
            bottom: Self.bottomInset,
            right: sideInset
        )
    }
}

// MARK: - UICollectionViewDataSource

extension AppsGridView: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        apps.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: AppCell.reuseIdentifier, for: indexPath)
        (cell as? AppCell)?.configure(with: app(at: indexPath))
        return cell
    }
}

// MARK: - UICollectionViewDelegate

extension AppsGridView: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, shouldHighlightItemAt indexPath: IndexPath) -> Bool {
        app(at: indexPath).isInstalled
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: false)
        let app = self.app(at: indexPath)
        guard app.isInstalled else { return }
        OpenAppUseCase()(app.identifier)
    }
}
