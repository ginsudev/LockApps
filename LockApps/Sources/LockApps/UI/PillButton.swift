//
//  PillButton.swift
//  LockApps
//

import UIKit

final class PillButton: UIButton {
    private static let titleSpacing: CGFloat = 8

    private let action: () -> Void

    init(title: String, symbolName: String, action: @escaping () -> Void) {
        self.action = action
        super.init(frame: .zero)

        backgroundColor = .white.withAlphaComponent(0.15)
        tintColor = .white
        clipsToBounds = true

        titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        setTitle(title, for: .normal)
        setTitleColor(.white, for: .normal)
        setImage(UIImage(systemName: symbolName, withConfiguration: UIImage.SymbolConfiguration(pointSize: 15)), for: .normal)

        // The space between the image and title has to be added to one side, and taken from the other.
        let spacing = Self.titleSpacing
        contentEdgeInsets = UIEdgeInsets(top: 11, left: 18, bottom: 11, right: 18 + spacing)
        titleEdgeInsets = UIEdgeInsets(top: 0, left: spacing, bottom: 0, right: -spacing)

        addTarget(self, action: #selector(wasTapped), for: .touchUpInside)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override var isHighlighted: Bool {
        didSet { alpha = isHighlighted ? 0.6 : 1 }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height / 2
    }

    @objc private func wasTapped() {
        action()
    }
}
