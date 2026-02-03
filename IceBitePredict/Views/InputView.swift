import SwiftUI

struct InputView: View {
    @StateObject private var viewModel = InputViewModel()
    
    var body: some View {
        ZStack {
            GradientBackground()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 8) {
                        FishIcon(size: 50, color: AppColors.primary)
                        
                        Text("Ice Bite Predict")
                            .font(AppFonts.title())
                            .foregroundColor(AppColors.textPrimary)
                        
                        Text("Enter current conditions")
                            .font(AppFonts.body())
                            .foregroundColor(AppColors.textSecondary)
                    }
                    .padding(.top, 20)
                    
                    // Input Form
                    VStack(spacing: 20) {
                        CustomTextField(
                            title: "Temperature (°C)",
                            placeholder: "e.g. -5",
                            text: $viewModel.temperatureText,
                            keyboardType: .numbersAndPunctuation,
                            icon: AnyView(ThermometerIcon(size: 24, color: AppColors.primary))
                        )
                        
                        CustomTextField(
                            title: "Pressure (mmHg)",
                            placeholder: "e.g. 760",
                            text: $viewModel.pressureText,
                            keyboardType: .numberPad,
                            icon: AnyView(BarometerIcon(size: 24, color: AppColors.primary))
                        )
                        
                        CloudPicker(selection: $viewModel.cloudiness)
                    }
                    .padding(20)
                    .cardStyle()
                    
                    // Calculate Button
                    PrimaryButton(
                        title: "Calculate Prediction",
                        action: {
                            hideKeyboard()
                            viewModel.calculatePrediction()
                        },
                        isEnabled: viewModel.isInputValid
                    )
                    .padding(.horizontal, 4)
                    
                    // Validation hint
                    if !viewModel.temperatureText.isEmpty || !viewModel.pressureText.isEmpty {
                        if !viewModel.isInputValid {
                            Text("Temperature: -50 to +20°C, Pressure: 680-800 mmHg")
                                .font(AppFonts.small())
                                .foregroundColor(AppColors.textSecondary)
                                .multilineTextAlignment(.center)
                        }
                    }
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
        }
        .fullScreenCover(isPresented: $viewModel.showResult) {
            if let prediction = viewModel.currentPrediction {
                ResultView(
                    prediction: prediction,
                    explanation: viewModel.explanation,
                    tips: viewModel.tips,
                    onDismiss: {
                        viewModel.resetResult()
                    }
                )
            }
        }
    }
    
    private func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
