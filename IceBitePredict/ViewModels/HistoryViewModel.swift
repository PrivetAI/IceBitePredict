import Foundation
import SwiftUI

class HistoryViewModel: ObservableObject {
    @Published var predictions: [Prediction] = []
    
    init() {
        loadPredictions()
    }
    
    func loadPredictions() {
        predictions = PredictionStorage.shared.loadPredictions()
    }
    
    func updateNote(for prediction: Prediction, note: String) {
        var updated = prediction
        updated.note = note.isEmpty ? nil : note
        PredictionStorage.shared.updatePrediction(updated)
        loadPredictions()
    }
    
    func deletePrediction(_ prediction: Prediction) {
        PredictionStorage.shared.deletePrediction(prediction)
        loadPredictions()
    }
    
    func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "en_US")
        return formatter.string(from: date)
    }
}
