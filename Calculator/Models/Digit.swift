//
//  Digit.swift
//  Calculator
//
//  Created by Arda Özdemir on 2025-02-09.
//

import Foundation

enum Digit : Int, CaseIterable, CustomStringConvertible{
    case zero, one, two, three, four, five, six, seven, eight, nine
    
    var description: String{
        "\(rawValue)"
    }
}
