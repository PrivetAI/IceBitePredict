import SwiftUI

enum Cloudiness: String, CaseIterable, Codable {
    case sunny = "sunny"
    case cloudy = "cloudy"
    case overcast = "overcast"
    case snow = "snow"
    
    var displayName: String {
        switch self {
        case .sunny: return "Sunny"
        case .cloudy: return "Cloudy"
        case .overcast: return "Overcast"
        case .snow: return "Snow"
        }
    }
    
    @ViewBuilder
    var icon: some View {
        switch self {
        case .sunny:
            SunIcon(size: 28, color: .yellow)
        case .cloudy:
            CloudIcon(size: 28, color: AppColors.textSecondary)
        case .overcast:
            OvercastIcon(size: 28, color: AppColors.textSecondary)
        case .snow:
            SnowIcon(size: 28, color: AppColors.textPrimary)
        }
    }
}

struct CloudPicker: View {
    @Binding var selection: Cloudiness
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Weather Conditions")
                .font(AppFonts.caption())
                .foregroundColor(AppColors.textSecondary)
            
            HStack(spacing: 8) {
                ForEach(Cloudiness.allCases, id: \.self) { condition in
                    CloudPickerItem(
                        condition: condition,
                        isSelected: selection == condition
                    ) {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selection = condition
                        }
                    }
                }
            }
        }
    }
}

struct CloudPickerItem: View {
    let condition: Cloudiness
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                condition.icon
                    .frame(height: 32)
                
                Text(condition.displayName)
                    .font(AppFonts.small())
                    .foregroundColor(isSelected ? AppColors.textPrimary : AppColors.textSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(isSelected ? AppColors.primary.opacity(0.2) : AppColors.surfaceLight)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? AppColors.primary : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}
