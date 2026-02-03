import SwiftUI

// MARK: - Design System
struct AppColors {
    static let primary = Color(red: 0.118, green: 0.533, blue: 0.898)      // #1E88E5
    static let secondary = Color(red: 0.0, green: 0.675, blue: 0.757)      // #00ACC1
    static let background = Color(red: 0.051, green: 0.106, blue: 0.165)   // #0D1B2A
    static let surface = Color(red: 0.106, green: 0.157, blue: 0.220)      // #1B2838
    static let surfaceLight = Color(red: 0.165, green: 0.220, blue: 0.290) // #2A3850
    static let textPrimary = Color(red: 0.910, green: 0.957, blue: 0.992)  // #E8F4FD
    static let textSecondary = Color(red: 0.650, green: 0.720, blue: 0.780)
    static let success = Color(red: 0.298, green: 0.686, blue: 0.314)      // #4CAF50
    static let warning = Color(red: 1.0, green: 0.596, blue: 0.0)          // #FF9800
    static let error = Color(red: 0.937, green: 0.325, blue: 0.314)        // #EF5350
}

struct AppFonts {
    static func title() -> Font {
        .system(size: 28, weight: .bold, design: .rounded)
    }
    
    static func headline() -> Font {
        .system(size: 20, weight: .semibold, design: .rounded)
    }
    
    static func body() -> Font {
        .system(size: 16, weight: .regular, design: .rounded)
    }
    
    static func caption() -> Font {
        .system(size: 14, weight: .regular, design: .rounded)
    }
    
    static func small() -> Font {
        .system(size: 12, weight: .regular, design: .rounded)
    }
}

// MARK: - Card Style Modifier
struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(AppColors.surface)
            .cornerRadius(16)
    }
}

extension View {
    func cardStyle() -> some View {
        modifier(CardStyle())
    }
}

// MARK: - Gradient Background
struct GradientBackground: View {
    var body: some View {
        LinearGradient(
            gradient: Gradient(colors: [
                AppColors.background,
                AppColors.background.opacity(0.95),
                Color(red: 0.02, green: 0.08, blue: 0.14)
            ]),
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}
