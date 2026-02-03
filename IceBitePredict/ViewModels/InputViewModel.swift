import Foundation
import SwiftUI

class InputViewModel: ObservableObject {
    @Published var temperatureText: String {
        didSet {
            LastInputStorage.shared.lastTemperature = temperatureText
        }
    }
    @Published var pressureText: String {
        didSet {
            LastInputStorage.shared.lastPressure = pressureText
        }
    }
    @Published var cloudiness: Cloudiness {
        didSet {
            LastInputStorage.shared.lastCloudiness = cloudiness
        }
    }
    
    @Published var showResult = false
    @Published var currentPrediction: Prediction?
    @Published var explanation: String = ""
    @Published var tips: [String] = []
    
    init() {
        self.temperatureText = LastInputStorage.shared.lastTemperature
        self.pressureText = LastInputStorage.shared.lastPressure
        self.cloudiness = LastInputStorage.shared.lastCloudiness
    }
    
    var isInputValid: Bool {
        guard let temp = Int(temperatureText),
              let pressure = Int(pressureText) else {
            return false
        }
        return temp >= -50 && temp <= 20 && pressure >= 680 && pressure <= 800
    }
    
    var temperature: Int? {
        Int(temperatureText)
    }
    
    var pressure: Int? {
        Int(pressureText)
    }
    
    func calculatePrediction() {
        guard let temp = temperature, let press = pressure else { return }
        
        let result = PredictionCalculator.calculate(
            temperature: temp,
            pressure: press,
            cloudiness: cloudiness
        )
        
        let prediction = Prediction(
            temperature: temp,
            pressure: press,
            cloudiness: cloudiness,
            score: result.score,
            result: result.level
        )
        
        // Save to history
        PredictionStorage.shared.addPrediction(prediction)
        
        // Update state
        self.currentPrediction = prediction
        self.explanation = result.explanation
        self.tips = result.tips
        self.showResult = true
    }
    
    func resetResult() {
        showResult = false
        currentPrediction = nil
        explanation = ""
        tips = []
    }
}
