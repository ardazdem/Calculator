//
//  Calculator.swift
//  Calculator
//
//  Created by Arda Özdemir on 2025-02-09.
//

import Foundation

struct Calculator{
    
    private struct ArithmeticExpression : Equatable{
        
        var number : Decimal
        var operation : ArithmeticOperation
        
        func evaluate(with secondNumber : Decimal)-> Decimal{
            switch operation {
            case .add:
                return number + secondNumber
            case .subtract:
                return number - secondNumber
            case .multiply:
                return number * secondNumber
            case .divide:
                return number / secondNumber
            }
        }
    }
    
    private var newNumber: Decimal? {
        didSet{
            
            guard newNumber != nil else{return}
            carryingNegative = false
            carryingDecimal = false
            carryingZeroCount = 0
            pressedClear = false
        }
    }
    
    private var expression :ArithmeticExpression?
    private var result : Decimal?
    private var carryingNegative: Bool = false
    private var carryingDecimal : Bool = false
    private var carryingZeroCount : Int = 0
    private var pressedClear: Bool = false
    
    var displayText: String{
        return getNumberString(forNumber: number, withCommas: true)
    }
    
    var showAllClear: Bool {
        (newNumber == nil && expression == nil && result == nil) || (result != nil && newNumber == nil)
    }
    
    var number: Decimal?{
        if pressedClear || carryingDecimal{
            return newNumber
        }
        return newNumber ?? expression?.number ?? result
    }
    private var containsDecimal: Bool {
        return getNumberString(forNumber: number).contains(".")
    }
    
    mutating func setDigit(_ digit: Digit){
        if containsDecimal && digit == .zero{
            carryingZeroCount += 1
        }else if canAddDigit(digit){
            let numberString = getNumberString(forNumber: newNumber)
            newNumber = Decimal(string: numberString.appending("\(digit.rawValue)"))
        }
    }
    mutating func setOperation(_ operation: ArithmeticOperation){
        if let existingExpression = expression, existingExpression.operation == operation {
                newNumber = existingExpression.number
                expression = nil
                return
        }
        guard var number = newNumber ?? result else { return }
        if let existingExpression = expression{
            number = existingExpression.evaluate(with: number)
        }
        expression = ArithmeticExpression(number: number, operation: operation)
        newNumber = nil
    }
    
    mutating func toggleSign(){
        if let number = newNumber{
            newNumber = -number
            return
        }
        
        carryingNegative.toggle()
    }
    
    mutating func setPercent(){
        if let number = newNumber{
            newNumber = number / 100
            return
        }
        if let number = result {
            result = number / 100
            return
        }
    }
    
    mutating func setDecimal() {
        if containsDecimal { return }
        carryingDecimal = true

        let currentNumberString = getNumberString(forNumber: newNumber)

        if !currentNumberString.contains(".") {
            newNumber = Decimal(string: currentNumberString + ".")
        }
    }
    
    mutating func evaluate(){
        guard let number = newNumber, let expressionToEvaluate = expression else {
            return}
        result = expressionToEvaluate.evaluate(with: number)
        expression = nil
        newNumber = nil
    }
    
    mutating func allClear(){
        newNumber = nil
        expression = nil
        result = nil
        carryingNegative = false
        carryingDecimal = false
        carryingZeroCount = 0
    }
    
    mutating func clear() {
        
        guard var numberString = newNumber.map({ getNumberString(forNumber: $0, withCommas: false) }) else {
            return
        }
        
        if result != nil, newNumber != nil {
                newNumber = nil
                result = nil
                carryingNegative = false
                carryingDecimal = false
                carryingZeroCount = 0
                return
        }

        if !numberString.isEmpty {
            numberString.removeLast()
        }

        if numberString.isEmpty || numberString == "-" {
            newNumber = nil
            carryingNegative = false
            carryingDecimal = false
            carryingZeroCount = 0
            return
        }

        newNumber = Decimal(string: numberString)
        carryingNegative = false
        carryingDecimal = false
    }
    
    func operationIsHighlighted(_ operation: ArithmeticOperation)->Bool{
        return expression?.operation == operation && newNumber == nil
    }
    
    private func getNumberString(forNumber number: Decimal?, withCommas: Bool = false) -> String {
        var numberString = (number?.description ?? "0")
        
        if carryingNegative {
            numberString.insert("-", at: numberString.startIndex)
        }
        
        if carryingDecimal, !numberString.contains(".") {
            numberString.append(".")
        }
        
        if carryingZeroCount > 0 {
            numberString.append(String(repeating: "0", count: carryingZeroCount))
        }
        
        return numberString
    }
    
    private func canAddDigit(_ digit: Digit)->Bool{
        return number != nil || digit != .zero
    }
}
