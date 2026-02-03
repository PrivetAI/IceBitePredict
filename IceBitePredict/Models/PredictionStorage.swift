import Foundation

class PredictionStorage {
    static let shared = PredictionStorage()
    
    private let fileManager = FileManager.default
    private let predictionsKey = "predictions.json"
    
    private var predictionsFileURL: URL {
        let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDirectory.appendingPathComponent(predictionsKey)
    }
    
    private init() {}
    
    // MARK: - Save & Load Predictions
    
    func savePredictions(_ predictions: [Prediction]) {
        do {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            let data = try encoder.encode(predictions)
            try data.write(to: predictionsFileURL)
        } catch {
            print("Error saving predictions: \(error)")
        }
    }
    
    func loadPredictions() -> [Prediction] {
        guard fileManager.fileExists(atPath: predictionsFileURL.path) else {
            return []
        }
        
        do {
            let data = try Data(contentsOf: predictionsFileURL)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            return try decoder.decode([Prediction].self, from: data)
        } catch {
            print("Error loading predictions: \(error)")
            return []
        }
    }
    
    func addPrediction(_ prediction: Prediction) {
        var predictions = loadPredictions()
        predictions.insert(prediction, at: 0) // Newest first
        savePredictions(predictions)
    }
    
    func updatePrediction(_ prediction: Prediction) {
        var predictions = loadPredictions()
        if let index = predictions.firstIndex(where: { $0.id == prediction.id }) {
            predictions[index] = prediction
            savePredictions(predictions)
        }
    }
    
    func deletePrediction(_ prediction: Prediction) {
        var predictions = loadPredictions()
        predictions.removeAll { $0.id == prediction.id }
        savePredictions(predictions)
    }
}

// MARK: - Last Input Storage
class LastInputStorage {
    static let shared = LastInputStorage()
    
    private let defaults = UserDefaults.standard
    
    private let temperatureKey = "lastTemperature"
    private let pressureKey = "lastPressure"
    private let cloudinessKey = "lastCloudiness"
    
    private init() {}
    
    var lastTemperature: String {
        get { defaults.string(forKey: temperatureKey) ?? "" }
        set { defaults.set(newValue, forKey: temperatureKey) }
    }
    
    var lastPressure: String {
        get { defaults.string(forKey: pressureKey) ?? "" }
        set { defaults.set(newValue, forKey: pressureKey) }
    }
    
    var lastCloudiness: Cloudiness {
        get {
            guard let raw = defaults.string(forKey: cloudinessKey),
                  let cloudiness = Cloudiness(rawValue: raw) else {
                return .cloudy
            }
            return cloudiness
        }
        set { defaults.set(newValue.rawValue, forKey: cloudinessKey) }
    }
}
