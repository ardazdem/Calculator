//
//  ArithmeticOperation.swift
//  Calculator
//
//  Created by Arda Özdemir on 2025-02-09.
//

import Foundation

enum ArithmeticOperation : CaseIterable, CustomStringConvertible{
    case add, subtract, multiply, divide
    
    var description: String{
        switch self{
        case .add:
            return "+"
        case .subtract:
            return "−"
        case .multiply:
            return "×"
        case .divide:
            return "÷"
        }
    }
}
