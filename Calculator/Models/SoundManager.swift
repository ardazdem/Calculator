import AVFoundation

enum SwingStyle {
    case none
    case light
    case dotted
}

class SoundManager {
    static let shared = SoundManager()
    private var audioPlayer: AVAudioPlayer?
    private var isPlayingSequence: Bool = false

    var bpm: Double = 120  // Beats per minute
    var swingStyle: SwingStyle = .none  // Selected swing style
    
    private var noteDuration: TimeInterval {
        return 60.0 / bpm
    }

    private func swingAdjustedDuration(for index: Int) -> TimeInterval {
        let base = noteDuration
        switch swingStyle {
        case .light:
            return index % 2 == 0 ? base * (7.0/6.0) : base * (5.0/6.0)
        case .dotted:
            return index % 2 == 0 ? base * (4.0/3.0) : base * (2.0/3.0)
        case .none:
            return base
        }
    }
    
    func playButtonSound(named soundName: String) {
        if let url = Bundle.main.url(forResource: soundName, withExtension: "wav") {
            do {
                audioPlayer = try AVAudioPlayer(contentsOf: url)
                audioPlayer?.play()
            } catch {
                print("Error playing sound: \(error.localizedDescription)")
            }
        } else {
            print("Sound file \(soundName).wav not found in bundle.")
        }
    }
    
    func playDigitSound(for number: Int) {
        guard (0...9).contains(number) else {
            print("Invalid digit: \(number)")
            return
        }
        let soundName = "drum\(number)"
        playButtonSound(named: soundName)
    }
    
    func playSequence(from numberString: String) {
        guard !isPlayingSequence else { return }
        isPlayingSequence = true

        let digits = numberString.compactMap { Int(String($0)) }
        var index = 0
        
        func playNextDigit() {
            guard isPlayingSequence else { return }
            if index < digits.count {
                let digit = digits[index]
                playDigitSound(for: digit)
                let delay = swingAdjustedDuration(for: index)
                index += 1
                DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                    playNextDigit()
                }
            } else {
                index = 0
                playNextDigit()
            }
        }

        playNextDigit()
    }

    func stopSequence() {
        isPlayingSequence = false
        audioPlayer?.stop()
    }
}
