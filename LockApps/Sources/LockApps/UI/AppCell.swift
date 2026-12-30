//
//  AppCell.swift
//  LockApps
//

import UIKit

final class AppCell: UICollectionViewCell {
    static let reuseIdentifier = "AppCell"

    /// The space between a cell's width and its icon's.
    private static let iconPadding: CGFloat = 25
    /// Icons are drawn at 60 points, and blur if they're much bigger.
    private static let maximumIconSize: CGFloat = 90
    private static let nameSpacing: CGFloat = 5
    private static let nameHeight: CGFloat = 20

    private let iconView = UIImageView()
    private let nameLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)

        iconView.contentMode = .scaleAspectFit
        iconView.tintColor = .white
        contentView.addSubview(iconView)

        nameLabel.font = .systemFont(ofSize: 13)
        nameLabel.textAlignment = .center
        nameLabel.textColor = .white
        nameLabel.adjustsFontSizeToFitWidth = true
        nameLabel.minimumScaleFactor = 0.8
        contentView.addSubview(nameLabel)

        isAccessibilityElement = true
        accessibilityTraits = .button
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    static func height(forWidth width: CGFloat) -> CGFloat {
        iconSize(forWidth: width) + nameSpacing + nameHeight
    }

    func configure(with app: FavouriteApp) {
        iconView.image = app.icon
        nameLabel.text = app.name
        accessibilityLabel = app.name
    }

    override var isHighlighted: Bool {
        didSet { iconView.alpha = isHighlighted ? 0.6 : 1 }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let iconSize = Self.iconSize(forWidth: bounds.width)
        iconView.frame = CGRect(x: (bounds.width - iconSize) / 2, y: 0, width: iconSize, height: iconSize)
        nameLabel.frame = CGRect(x: 0, y: iconSize + Self.nameSpacing, width: bounds.width, height: Self.nameHeight)
    }

    private static func iconSize(forWidth width: CGFloat) -> CGFloat {
        min(max(width - iconPadding, 0), maximumIconSize)
    }
}
