//
//  SwiftUI+Fonts.swift
//  Calculator
//
//  Created by Arda Özdemir on 2025-02-09.
//

import SwiftUI

extension Font {
    static func neueMontreal(fontWeight: Font.Weight = .medium, size: CGFloat = 32) -> Font {
        return Font.custom(CustomFont(weight: fontWeight).rawValue, size: size)
    }
}

enum CustomFont: String {
    case book = "PPNeueMontreal-Book"
    case medium = "PPNeueMontreal-Medium"
    
    init(weight: Font.Weight) {
        switch weight {
        case .regular:
            self = .book
        case .medium, .semibold, .bold:
            self = .medium
        default:
            self = .book
        }
    }
}
