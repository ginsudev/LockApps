//
//  EmptyNoticeView.swift
//  LockApps
//

import UIKit

/// Shown when the user hasn't chosen any apps.
final class EmptyNoticeView: UIStackView {
    init() {
        super.init(frame: .zero)
        axis = .vertical
        alignment = .center
        spacing = 20

        let label = UILabel()
        label.text = Copy.emptyNotice
        label.textColor = .white
        label.textAlignment = .center
        label.numberOfLines = 0
        addArrangedSubview(label)

        let button = PillButton(title: Copy.openSettings, symbolName: "gear") {
            OpenAppUseCase()("com.apple.Preferences")
        }
        addArrangedSubview(button)
    }

    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
