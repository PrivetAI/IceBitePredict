import SwiftUI

struct ResultView: View {
    let prediction: Prediction
    let explanation: String
    let tips: [String]
    let onDismiss: () -> Void
    
    var body: some View {
        ZStack {
            GradientBackground()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Close button
                    HStack {
                        Spacer()
                        Button(action: onDismiss) {
                            ZStack {
                                Circle()
                                    .fill(AppColors.surface)
                                    .frame(width: 40, height: 40)
                                
                                // X icon
                                VStack {
                                    Rectangle()
                                        .fill(AppColors.textSecondary)
                                        .frame(width: 16, height: 2)
                                        .rotationEffect(.degrees(45))
                                    Rectangle()
                                        .fill(AppColors.textSecondary)
                                        .frame(width: 16, height: 2)
                                        .rotationEffect(.degrees(-45))
                                        .offset(y: -2)
                                }
                            }
                        }
                    }
                    .padding(.top, 10)
                    
                    // Main Indicator
                    BiteIndicator(
                        level: prediction.result,
                        score: prediction.score,
                        showScore: true,
                        size: .large
                    )
                    .padding(.vertical, 10)
                    
                    // Input Summary
                    HStack(spacing: 16) {
                        InputSummaryItem(
                            icon: AnyView(ThermometerIcon(size: 20, color: AppColors.primary)),
                            value: "\(prediction.temperature)°C"
                        )
                        
                        InputSummaryItem(
                            icon: AnyView(BarometerIcon(size: 20, color: AppColors.primary)),
                            value: "\(prediction.pressure) mmHg"
                        )
                        
                        InputSummaryItem(
                            icon: AnyView(prediction.cloudiness.icon),
                            value: prediction.cloudiness.displayName
                        )
                    }
                    .padding(.vertical, 12)
                    .padding(.horizontal, 16)
                    .background(AppColors.surface)
                    .cornerRadius(12)
                    
                    // Explanation
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Analysis")
                            .font(AppFonts.headline())
                            .foregroundColor(AppColors.textPrimary)
                        
                        Text(explanation)
                            .font(AppFonts.body())
                            .foregroundColor(AppColors.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .cardStyle()
                    
                    // Tips Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("What This Means")
                            .font(AppFonts.headline())
                            .foregroundColor(AppColors.textPrimary)
                        
                        VStack(alignment: .leading, spacing: 10) {
                            ForEach(tips, id: \.self) { tip in
                                HStack(alignment: .top, spacing: 10) {
                                    Circle()
                                        .fill(prediction.result.color)
                                        .frame(width: 6, height: 6)
                                        .offset(y: 7)
                                    
                                    Text(tip)
                                        .font(AppFonts.body())
                                        .foregroundColor(AppColors.textSecondary)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .cardStyle()
                    
                    // Done Button
                    PrimaryButton(title: "Done", action: onDismiss)
                        .padding(.top, 8)
                    
                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

struct InputSummaryItem: View {
    let icon: AnyView
    let value: String
    
    var body: some View {
        VStack(spacing: 6) {
            icon
                .frame(width: 24, height: 24)
            
            Text(value)
                .font(AppFonts.caption())
                .foregroundColor(AppColors.textPrimary)
        }
        .frame(maxWidth: .infinity)
    }
}
