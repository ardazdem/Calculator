//
//  CalculatorView.swift
//  Calculator
//
//  Created by Arda Özdemir on 2025-02-09.
//

import SwiftUI
import AudioToolbox

struct CalculatorView: View {
    
    @EnvironmentObject private var viewModel : ViewModel
    @State private var isMusicOn = false
    @State private var showingBPMControl = false
    @State private var bpm: Double = 100
    @State private var swingLevel: Int = 0  // 0 = low, 1 = medium, 2 = high

    init() {
        SoundManager.shared.bpm = bpm
    }

    var body: some View {
        VStack {
            HStack {
                bpmControl
                Spacer()
                swingControl
            }
            .padding(.horizontal, 14)
            Spacer()
            displayText
            buttonPad
        }
        .padding(12)
        .background(Color("backgroundColor"))
    }
    private var swingControl: some View {
        let symbolName: String
        switch swingLevel {
        case 1:
            symbolName = "dial.medium"
        case 2:
            symbolName = "dial.high"
        default:
            symbolName = "dial.low"
        }

        return Button(action: {
            swingLevel = (swingLevel + 1) % 3
            switch swingLevel {
            case 1:
                SoundManager.shared.swingStyle = .light
            case 2:
                SoundManager.shared.swingStyle = .dotted
            default:
                SoundManager.shared.swingStyle = .none
            }
        }) {
            Image(systemName: symbolName)
                .foregroundColor(swingLevel == 0 ? .white : Color("orangeStrokeColor"))
                .font(.system(size: 20, weight: .medium))
        }
    }
}

struct CalculatorView_Previews: PreviewProvider {
    static var previews: some View{
        CalculatorView()
            .environmentObject(CalculatorView.ViewModel())
    }
}

extension CalculatorView{
    private var displayText: some View{
        Text(viewModel.displayText)
            .padding()
            .foregroundColor(.white)
            .frame(maxWidth: .infinity, alignment: .trailing)
            .font(.neueMontreal(fontWeight: .regular, size: 90))
            .lineLimit(1)
            .minimumScaleFactor(0.75)
        
    }
    private var buttonPad: some View{
        VStack(spacing: 12){
            ForEach(viewModel.buttonTypes,id: \.self){row in
                HStack(spacing: 12){
                    ForEach(row, id: \.self) { buttonType in
                        CalculatorButton(buttonType: buttonType)
                        }
                    }
                }
            }
        }
    private var bpmControl: some View {
        VStack(alignment: .leading, spacing: 4) {
            Button(action: {
                showingBPMControl.toggle()
            }) {
                HStack(spacing: 4) {
                    Image(systemName: "metronome")
                        .foregroundColor(.white)
                    Text("\(Int(bpm))")
                        .foregroundColor(.white)
                        .font(.neueMontreal(fontWeight: .regular, size: 20))
                }
            }
            if showingBPMControl {
                Slider(value: $bpm, in: 60...180, step: 1)
                    .accentColor(.white)
                    .onChange(of: bpm) {
                        SoundManager.shared.bpm = bpm
                    }
            }
        }
    }
    }
