import Foundation

struct Prediction: Codable, Identifiable {
    let id: UUID
    let date: Date
    let temperature: Int
    let pressure: Int
    let cloudiness: Cloudiness
    let score: Int
    let result: BiteLevel
    var note: String?
    
    init(
        id: UUID = UUID(),
        date: Date = Date(),
        temperature: Int,
        pressure: Int,
        cloudiness: Cloudiness,
        score: Int,
        result: BiteLevel,
        note: String? = nil
    ) {
        self.id = id
        self.date = date
        self.temperature = temperature
        self.pressure = pressure
        self.cloudiness = cloudiness
        self.score = score
        self.result = result
        self.note = note
    }
}

// MARK: - Prediction Algorithm
struct PredictionCalculator {
    
    static func calculate(temperature: Int, pressure: Int, cloudiness: Cloudiness) -> (score: Int, level: BiteLevel, explanation: String, tips: [String]) {
        
        var temperatureScore = 0
        var temperatureExplanation = ""
        
        // Temperature scoring (max 35 points)
        switch temperature {
        case -5...2:
            temperatureScore = 35
            temperatureExplanation = "Temperature is optimal for winter fishing"
        case -10 ..< -5:
            temperatureScore = 25
            temperatureExplanation = "Temperature is good, fish are still active"
        case -15 ..< -10:
            temperatureScore = 15
            temperatureExplanation = "Cold conditions reduce fish activity"
        case ..<(-15):
            temperatureScore = 5
            temperatureExplanation = "Very cold, minimal fish activity expected"
        case 3...10:
            temperatureScore = 20
            temperatureExplanation = "Warming temperatures, be cautious of ice conditions"
        default:
            temperatureScore = 10
            temperatureExplanation = "Temperature is outside typical winter fishing range"
        }
        
        var pressureScore = 0
        var pressureExplanation = ""
        
        // Pressure scoring (max 40 points)
        switch pressure {
        case 755...765:
            pressureScore = 40
            pressureExplanation = "Pressure is stable and ideal"
        case 745..<755, 766...775:
            pressureScore = 30
            pressureExplanation = "Pressure is slightly off optimal but still good"
        case 735..<745, 776...785:
            pressureScore = 15
            pressureExplanation = "Significant pressure deviation reduces bite"
        default:
            pressureScore = 5
            pressureExplanation = "Extreme pressure conditions, poor bite expected"
        }
        
        var cloudinessScore = 0
        var cloudinessExplanation = ""
        
        // Cloudiness scoring (max 25 points)
        switch cloudiness {
        case .cloudy:
            cloudinessScore = 25
            cloudinessExplanation = "Cloudy skies provide ideal diffused light"
        case .overcast:
            cloudinessScore = 20
            cloudinessExplanation = "Overcast conditions are good for fishing"
        case .sunny:
            cloudinessScore = 15
            cloudinessExplanation = "Bright sun can make fish more cautious"
        case .snow:
            cloudinessScore = 10
            cloudinessExplanation = "Snowfall reduces visibility and fish activity"
        }
        
        let totalScore = temperatureScore + pressureScore + cloudinessScore
        
        let level: BiteLevel
        if totalScore >= 70 {
            level = .high
        } else if totalScore >= 40 {
            level = .medium
        } else {
            level = .low
        }
        
        // Build explanation
        var explanations: [String] = []
        if pressureScore >= 30 {
            explanations.append(pressureExplanation)
        }
        if temperatureScore >= 25 {
            explanations.append(temperatureExplanation.lowercased())
        }
        if cloudinessScore >= 20 {
            explanations.append(cloudinessExplanation.lowercased())
        }
        
        let explanation: String
        if level == .high {
            explanation = "Great conditions! \(explanations.prefix(2).joined(separator: " and ")). Fish should be feeding actively."
        } else if level == .medium {
            explanation = "Moderate conditions. \(explanations.first ?? "Conditions are acceptable"). Patience may be required."
        } else {
            var lowExplanations: [String] = []
            if pressureScore < 30 { lowExplanations.append(pressureExplanation.lowercased()) }
            if temperatureScore < 25 { lowExplanations.append(temperatureExplanation.lowercased()) }
            if cloudinessScore < 20 { lowExplanations.append(cloudinessExplanation.lowercased()) }
            explanation = "Challenging conditions. \(lowExplanations.prefix(2).joined(separator: " and ").capitalized). Consider adjusting your approach."
        }
        
        // Tips based on level
        let tips: [String]
        switch level {
        case .high:
            tips = [
                "Try your favorite spots first",
                "Standard bait should work well",
                "Fish may be active at various depths",
                "Good day for longer fishing sessions"
            ]
        case .medium:
            tips = [
                "Try different depths to find active fish",
                "Consider using smaller or more natural bait",
                "Move locations if no bites in 20-30 minutes",
                "Early morning or late afternoon may be better"
            ]
        case .low:
            tips = [
                "Focus on deeper water where fish shelter",
                "Use smallest possible bait and slow movements",
                "Be very patient between location changes",
                "Consider a shorter fishing session",
                "Try areas with underwater structure"
            ]
        }
        
        return (totalScore, level, explanation, tips)
    }
}
