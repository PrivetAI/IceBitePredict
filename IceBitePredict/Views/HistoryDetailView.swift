import SwiftUI

struct HistoryDetailView: View {
    let prediction: Prediction
    let onSave: (String) -> Void
    let onDelete: () -> Void
    
    @State private var noteText: String
    @Environment(\.presentationMode) var presentationMode
    @State private var showDeleteAlert = false
    
    init(prediction: Prediction, onSave: @escaping (String) -> Void, onDelete: @escaping () -> Void) {
        self.prediction = prediction
        self.onSave = onSave
        self.onDelete = onDelete
        self._noteText = State(initialValue: prediction.note ?? "")
    }
    
    var body: some View {
        ZStack {
            GradientBackground()
            
            ScrollView {
                VStack(spacing: 20) {
                    // Header with close
                    HStack {
                        Text("Prediction Details")
                            .font(AppFonts.headline())
                            .foregroundColor(AppColors.textPrimary)
                        
                        Spacer()
                        
                        Button(action: {
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            ZStack {
                                Circle()
                                    .fill(AppColors.surface)
                                    .frame(width: 36, height: 36)
                                
                                VStack {
                                    Rectangle()
                                        .fill(AppColors.textSecondary)
                                        .frame(width: 14, height: 2)
                                        .rotationEffect(.degrees(45))
                                    Rectangle()
                                        .fill(AppColors.textSecondary)
                                        .frame(width: 14, height: 2)
                                        .rotationEffect(.degrees(-45))
                                        .offset(y: -2)
                                }
                            }
                        }
                    }
                    .padding(.top, 20)
                    
                    // Bite Indicator
                    BiteIndicator(
                        level: prediction.result,
                        score: prediction.score,
                        showScore: true,
                        size: .medium
                    )
                    
                    // Date
                    Text(formatDetailDate(prediction.date))
                        .font(AppFonts.body())
                        .foregroundColor(AppColors.textSecondary)
                    
                    // Conditions Card
                    VStack(spacing: 16) {
                        Text("Conditions")
                            .font(AppFonts.headline())
                            .foregroundColor(AppColors.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        HStack(spacing: 20) {
                            DetailConditionItem(
                                icon: AnyView(ThermometerIcon(size: 24, color: AppColors.primary)),
                                label: "Temperature",
                                value: "\(prediction.temperature)°C"
                            )
                            
                            DetailConditionItem(
                                icon: AnyView(BarometerIcon(size: 24, color: AppColors.primary)),
                                label: "Pressure",
                                value: "\(prediction.pressure) mmHg"
                            )
                            
                            DetailConditionItem(
                                icon: AnyView(prediction.cloudiness.icon),
                                label: "Weather",
                                value: prediction.cloudiness.displayName
                            )
                        }
                    }
                    .padding(16)
                    .cardStyle()
                    
                    // Notes Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Notes")
                            .font(AppFonts.headline())
                            .foregroundColor(AppColors.textPrimary)
                        
                        Text("Add a note about how the fishing actually went")
                            .font(AppFonts.caption())
                            .foregroundColor(AppColors.textSecondary)
                        
                        TextEditor(text: $noteText)
                            .font(AppFonts.body())
                            .foregroundColor(AppColors.textPrimary)
                            .frame(minHeight: 100)
                            .padding(12)
                            .background(AppColors.surfaceLight)
                            .cornerRadius(12)
                            .onAppear {
                                UITextView.appearance().backgroundColor = .clear
                            }
                    }
                    .padding(16)
                    .cardStyle()
                    
                    // Save Button
                    PrimaryButton(title: "Save Note") {
                        onSave(noteText)
                        presentationMode.wrappedValue.dismiss()
                    }
                    
                    // Delete Button
                    Button(action: {
                        showDeleteAlert = true
                    }) {
                        Text("Delete Prediction")
                            .font(AppFonts.body())
                            .foregroundColor(AppColors.error)
                    }
                    .padding(.top, 8)
                    
                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
            }
        }
        .alert(isPresented: $showDeleteAlert) {
            Alert(
                title: Text("Delete Prediction"),
                message: Text("Are you sure you want to delete this prediction?"),
                primaryButton: .destructive(Text("Delete")) {
                    onDelete()
                },
                secondaryButton: .cancel()
            )
        }
    }
    
    private func formatDetailDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d, yyyy 'at' h:mm a"
        formatter.locale = Locale(identifier: "en_US")
        return formatter.string(from: date)
    }
}

struct DetailConditionItem: View {
    let icon: AnyView
    let label: String
    let value: String
    
    var body: some View {
        VStack(spacing: 8) {
            icon
                .frame(width: 28, height: 28)
            
            Text(value)
                .font(AppFonts.body())
                .foregroundColor(AppColors.textPrimary)
            
            Text(label)
                .font(AppFonts.small())
                .foregroundColor(AppColors.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}
