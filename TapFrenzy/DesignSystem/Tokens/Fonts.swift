//
//  Fonts.swift
//  TapFrenzy
//
//  Created by Shamal Rathnayake on 2026-12-06.
//

import SwiftUI

enum FredokaWeight {
    case medium, semibold, bold

    var fontName: String {
        switch self {
        case .medium: "Fredoka-Medium"
        case .semibold: "Fredoka-SemiBold"
        case .bold: "Fredoka-Bold"
        }
    }
}

extension Font {
    static func display(_ size: CGFloat) -> Font {
        .custom("LilitaOne", size: size)
    }

    static func ui(_ size: CGFloat, _ weight: FredokaWeight = .semibold) -> Font {
        .custom(weight.fontName, size: size)
    }
}
