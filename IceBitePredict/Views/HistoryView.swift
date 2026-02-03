import SwiftUI

struct HistoryView: View {
    @StateObject private var viewModel = HistoryViewModel()
    @State private var selectedPrediction: Prediction?
    
    var body: some View {
        ZStack {
            GradientBackground()
            
            VStack(spacing: 0) {
                // Header
                VStack(spacing: 8) {
                    Text("History")
                        .font(AppFonts.title())
                        .foregroundColor(AppColors.textPrimary)
                    
                    Text("Your past predictions")
                        .font(AppFonts.body())
                        .foregroundColor(AppColors.textSecondary)
                }
                .padding(.top, 20)
                .padding(.bottom, 16)
                
                if viewModel.predictions.isEmpty {
                    Spacer()
                    
                    VStack(spacing: 16) {
                        HistoryIcon(size: 60, color: AppColors.textSecondary.opacity(0.5))
                        
                        Text("No predictions yet")
                            .font(AppFonts.headline())
                            .foregroundColor(AppColors.textSecondary)
                        
                        Text("Make your first prediction\nto see it here")
                            .font(AppFonts.body())
                            .foregroundColor(AppColors.textSecondary.opacity(0.7))
                            .multilineTextAlignment(.center)
                    }
                    
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(viewModel.predictions) { prediction in
                                HistoryRow(
                                    prediction: prediction,
                                    formattedDate: viewModel.formatDate(prediction.date)
                                )
                                .onTapGesture {
                                    selectedPrediction = prediction
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 100)
                    }
                }
            }
        }
        .sheet(item: $selectedPrediction) { prediction in
            HistoryDetailView(
                prediction: prediction,
                onSave: { note in
                    viewModel.updateNote(for: prediction, note: note)
                },
                onDelete: {
                    viewModel.deletePrediction(prediction)
                    selectedPrediction = nil
                }
            )
        }
        .onAppear {
            viewModel.loadPredictions()
        }
    }
}

struct HistoryRow: View {
    let prediction: Prediction
    let formattedDate: String
    
    var body: some View {
        HStack(spacing: 12) {
            // Bite indicator mini
            BiteIndicator(
                level: prediction.result,
                score: prediction.score,
                showScore: false,
                size: .small
            )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(formattedDate)
                    .font(AppFonts.body())
                    .foregroundColor(AppColors.textPrimary)
                
                HStack(spacing: 12) {
                    Text("\(prediction.temperature)°C")
                        .font(AppFonts.caption())
                        .foregroundColor(AppColors.textSecondary)
                    
                    Text("\(prediction.pressure) mmHg")
                        .font(AppFonts.caption())
                        .foregroundColor(AppColors.textSecondary)
                    
                    Text(prediction.cloudiness.displayName)
                        .font(AppFonts.caption())
                        .foregroundColor(AppColors.textSecondary)
                }
                
                if let note = prediction.note, !note.isEmpty {
                    Text(note)
                        .font(AppFonts.small())
                        .foregroundColor(AppColors.primary)
                        .lineLimit(1)
                }
            }
            
            Spacer()
            
            // Arrow indicator
            Triangle()
                .fill(AppColors.textSecondary.opacity(0.5))
                .frame(width: 8, height: 12)
                .rotationEffect(.degrees(90))
        }
        .padding(16)
        .cardStyle()
    }
}
