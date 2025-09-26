import Foundation
import Combine

extension CalculatorView {
    final class ViewModel: ObservableObject{
        
        @Published private var calculator = Calculator()
        @Published private var isPlaying = false
        
        var displayText: String {
            return calculator.displayText
        }
        
        var buttonTypes: [[ButtonType]] {
            let clearType: ButtonType = calculator.showAllClear ? .allClear : .clear
            let playType: ButtonType = isPlaying ? .startPlay(isPlaying: true) : .startPlay(isPlaying: false)
            return [
                [clearType, .negative, .percent, .operation(.divide)],
                [.digit(.seven), .digit(.eight), .digit(.nine), .operation(.multiply)],
                [.digit(.four), .digit(.five), .digit(.six), .operation(.subtract)],
                [.digit(.one), .digit(.two), .digit(.three), .operation(.add)],
                [playType, .digit(.zero), .decimal, .equals]
            ]
        }
        
        func performAction(for buttonType: ButtonType) {
            switch buttonType {
            case .digit(let digit):
                calculator.setDigit(digit)
            case .operation(let operation):
                calculator.setOperation(operation)
            case .negative:
                calculator.toggleSign()
            case .percent:
                calculator.setPercent()
            case .decimal:
                calculator.setDecimal()
            case .equals:
                calculator.evaluate()
            case .allClear:
                calculator.allClear()
            case .clear:
                calculator.clear()
            case .startPlay(let isPlaying):
                if isPlaying {
                    SoundManager.shared.stopSequence()
                    self.isPlaying = false
                } else {
                    SoundManager.shared.playSequence(from: calculator.displayText)
                    self.isPlaying = true
                }
            }
        }
        
        func buttonTypeIsHighlighted(buttonType: ButtonType) -> Bool {
            guard case .operation(let operation) = buttonType else {
                return false
            }
            return calculator.operationIsHighlighted(operation)
        }
    }
}
