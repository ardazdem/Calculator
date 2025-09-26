//
//  CalculatorButton.swift
//  Calculator
//
//  Created by Arda Özdemir on 2025-02-09.
//

import SwiftUI
import AudioToolbox

extension CalculatorView {
    struct CalculatorButton: View {
        
        let buttonType: ButtonType
        
        @EnvironmentObject private var viewModel: ViewModel
        
        
        var body: some View {
            Button(action: {
                if case .digit(let digit) = buttonType {
                    SoundManager.shared.playDigitSound(for: digit.rawValue)
                }
                viewModel.performAction(for: buttonType)
            }) {
                if let iconName = buttonType.iconName {
                    Image(systemName: iconName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 18, height: 18)
                } else {
                    Text(buttonType.description)
                }
            }
            .buttonStyle(
                CalculatorButtonStyle(
                    size: getButtonSize(),
                    strokeBorder: getStrokeStyle(),
                    backgroundColor: getBackgroundColor(),
                    foregroundColor: getForegroundColor(),
                    strokeColor: getStrokeColor(),
                    buttonType: buttonType
                )
            )
        }
        
        private func getButtonSize() -> CGFloat {
            let screenWidth = UIScreen.main.bounds.width
            let buttonCount: CGFloat = 4
            let spacingCount = buttonCount + 1
            return (screenWidth - (spacingCount * 12)) / buttonCount
        }
        
        private func getStrokeStyle() -> CGFloat {
            let screenWidth = UIScreen.main.bounds.width
            let buttonCount: CGFloat = 4
            let spacingCount = buttonCount + 1
            return ((screenWidth - (spacingCount * 12)) / buttonCount) / 10
        }
        
        private func getBackgroundColor() -> Color {
            return viewModel.buttonTypeIsHighlighted(buttonType: buttonType) ?
                buttonType.foregroundColor : buttonType.backgroundColor
        }
        
        private func getForegroundColor() -> Color {
            return viewModel.buttonTypeIsHighlighted(buttonType: buttonType) ?
                buttonType.backgroundColor : buttonType.foregroundColor
        }
        
        private func getStrokeColor() -> Color {
            return viewModel.buttonTypeIsHighlighted(buttonType: buttonType) ?
                buttonType.strokeColor : buttonType.strokeColor
        }
        
        private func getShadowColor() -> Color {
            return buttonType.shadowColor
        }
    }
}
