//
//  ButtonType.swift
//  Calculator
//
//  Created by Arda Özdemir on 2025-02-09.
//

import Foundation
import SwiftUI

enum ButtonType: Hashable, CustomStringConvertible {
    case digit(_ digit: Digit)
    case operation(_ operation: ArithmeticOperation)
    case negative
    case percent
    case decimal
    case equals
    case allClear
    case clear
    case startPlay(isPlaying: Bool)  // Add state for playing
    
    var description: String {
        switch self {
        case .digit(let digit):
            return digit.description
        case .operation(let operation):
            return operation.description
        case .negative:
            return "±"
        case .percent:
            return "%"
        case .decimal:
            return "."
        case .equals:
            return "="
        case .allClear:
            return "AC"
        case .clear:
            return "C"
        case .startPlay(let isPlaying):
            return isPlaying ? "Pause" : "Play"
        }
    }
    
    var iconName: String? {
        switch self {
        case .startPlay(let isPlaying):
            return isPlaying ? "pause.fill" : "play.fill"
        case .clear:
            return "delete.left"
        case .negative:
            return "plus.forwardslash.minus"
        case .percent:
            return "percent"
        default:
            return nil
        }
    }
    
    var backgroundColor: Color {
        switch self {
        case .digit, .decimal, .startPlay:
            return Color("darkGreyFillColor")
        case .operation, .equals:
            return Color("orangeFillColor")
        case .negative, .percent, .allClear, .clear:
            return Color("lightGreyFillColor")
        }
    }
    
    var foregroundColor: Color {
        return .white
    }
    
    var strokeColor: Color {
        switch self {
        case .digit, .decimal, .startPlay:
            return Color("darkGreyStrokeColor")
        case .operation, .equals:
            return Color("orangeStrokeColor")
        case .negative, .percent, .allClear, .clear:
            return Color("lightGreyStrokeColor")
        }
    }
    
    var shadowColor: Color {
        switch self {
        case .startPlay(let isPlaying):
            return isPlaying ? Color("orangeFillColor").opacity(0.9) : .clear
        default:
            return .clear
        }
    }
}
