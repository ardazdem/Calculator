//
//  CalculatorButtonStyle.swift
//  Calculator
//
//  Created by Arda Özdemir on 2025-02-09.
//

import SwiftUI

struct CalculatorButtonStyle: ButtonStyle{
    
    var size: CGFloat
    var strokeBorder: CGFloat
    var backgroundColor: Color
    var foregroundColor: Color
    var strokeColor: Color
    var buttonType: ButtonType
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.neueMontreal(
                fontWeight: .medium,
                            size: buttonType == .allClear ? 20 : 32
                        ))
            .frame(width: size,height: size)
            .background(backgroundColor)
            .foregroundColor(foregroundColor)
            .overlay(RoundedRectangle(cornerRadius: 20)
                .stroke(strokeColor, lineWidth: strokeBorder))
            .overlay{
                if configuration.isPressed{
                    Color(white: 1.0,opacity: 0.2)
                }
            }
            .cornerRadius(20)
            .shadow(color: buttonType.shadowColor, radius: 6, x: 0, y: 0.8)
    }
}
