import SwiftUI

enum BiteLevel: String, Codable {
    case high = "high"
    case medium = "medium"
    case low = "low"
    
    var displayName: String {
        switch self {
        case .high: return "High Bite"
        case .medium: return "Medium Bite"
        case .low: return "Low Bite"
        }
    }
    
    var color: Color {
        switch self {
        case .high: return AppColors.success
        case .medium: return AppColors.warning
        case .low: return AppColors.error
        }
    }
    
    var shortName: String {
        switch self {
        case .high: return "High"
        case .medium: return "Medium"
        case .low: return "Low"
        }
    }
}

struct BiteIndicator: View {
    let level: BiteLevel
    let score: Int
    var showScore: Bool = true
    var size: BiteIndicatorSize = .large
    
    enum BiteIndicatorSize {
        case small, medium, large
        
        var circleSize: CGFloat {
            switch self {
            case .small: return 60
            case .medium: return 100
            case .large: return 160
            }
        }
        
        var iconSize: CGFloat {
            switch self {
            case .small: return 24
            case .medium: return 40
            case .large: return 60
            }
        }
        
        var fontSize: Font {
            switch self {
            case .small: return AppFonts.caption()
            case .medium: return AppFonts.body()
            case .large: return AppFonts.headline()
            }
        }
    }
    
    var body: some View {
        VStack(spacing: size == .large ? 16 : 8) {
            ZStack {
                // Outer glow
                Circle()
                    .fill(level.color.opacity(0.15))
                    .frame(width: size.circleSize + 30, height: size.circleSize + 30)
                
                // Main circle
                Circle()
                    .fill(
                        RadialGradient(
                            gradient: Gradient(colors: [
                                level.color.opacity(0.8),
                                level.color
                            ]),
                            center: .center,
                            startRadius: 0,
                            endRadius: size.circleSize / 2
                        )
                    )
                    .frame(width: size.circleSize, height: size.circleSize)
                    .shadow(color: level.color.opacity(0.5), radius: 12, y: 4)
                
                // Fish icon
                FishIcon(size: size.iconSize, color: .white)
            }
            
            if showScore {
                VStack(spacing: 4) {
                    Text(level.displayName)
                        .font(size == .large ? AppFonts.title() : size.fontSize)
                        .fontWeight(.bold)
                        .foregroundColor(AppColors.textPrimary)
                    
                    if size == .large {
                        Text("Score: \(score)/100")
                            .font(AppFonts.body())
                            .foregroundColor(AppColors.textSecondary)
                    }
                }
            }
        }
    }
}

// Compact version for list items
struct BiteIndicatorCompact: View {
    let level: BiteLevel
    
    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(level.color)
                .frame(width: 10, height: 10)
            
            Text(level.shortName)
                .font(AppFonts.caption())
                .foregroundColor(level.color)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(level.color.opacity(0.15))
        .cornerRadius(8)
    }
}
