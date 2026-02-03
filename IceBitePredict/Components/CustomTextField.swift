import SwiftUI

struct CustomTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    var icon: AnyView? = nil
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(AppFonts.caption())
                .foregroundColor(AppColors.textSecondary)
            
            HStack(spacing: 12) {
                if let icon = icon {
                    icon
                        .frame(width: 24, height: 24)
                }
                
                TextField("", text: $text)
                    .font(AppFonts.body())
                    .foregroundColor(AppColors.textPrimary)
                    .keyboardType(keyboardType)
                    .placeholder(when: text.isEmpty) {
                        Text(placeholder)
                            .font(AppFonts.body())
                            .foregroundColor(AppColors.textSecondary.opacity(0.5))
                    }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(AppColors.surfaceLight)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(AppColors.primary.opacity(0.3), lineWidth: 1)
            )
        }
    }
}

// Placeholder modifier for TextField
extension View {
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content
    ) -> some View {
        ZStack(alignment: alignment) {
            placeholder().opacity(shouldShow ? 1 : 0)
            self
        }
    }
}
