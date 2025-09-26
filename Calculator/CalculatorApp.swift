//
//  CalculatorApp.swift
//  Calculator
//
//  Created by Arda Özdemir on 2025-02-09.
//

import SwiftUI

@main
struct CalculatorApp: App {
    var body: some Scene {
        WindowGroup {
            CalculatorView()
                .environmentObject(CalculatorView.ViewModel())
        }
    }
}
