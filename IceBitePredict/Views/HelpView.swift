import SwiftUI

struct HelpView: View {
    var body: some View {
        ZStack {
            GradientBackground()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 8) {
                        HelpIcon(size: 50, color: AppColors.primary)
                        
                        Text("Fishing Guide")
                            .font(AppFonts.title())
                            .foregroundColor(AppColors.textPrimary)
                        
                        Text("How conditions affect fish activity")
                            .font(AppFonts.body())
                            .foregroundColor(AppColors.textSecondary)
                    }
                    .padding(.top, 20)
                    
                    // Temperature Section
                    HelpSection(
                        icon: AnyView(ThermometerIcon(size: 28, color: AppColors.primary)),
                        title: "Temperature",
                        description: "Water temperature under the ice remains relatively stable, but air temperature affects fish metabolism and feeding patterns.",
                        tableData: [
                            ("-5°C to +2°C", "Optimal", "Fish are most active in mild winter conditions"),
                            ("-10°C to -5°C", "Good", "Fish still feed actively but may be slower"),
                            ("-15°C to -10°C", "Moderate", "Reduced activity, fish conserve energy"),
                            ("Below -15°C", "Poor", "Minimal movement, fish are lethargic"),
                            ("Above +2°C", "Variable", "Warming can trigger feeding but ice safety concerns")
                        ]
                    )
                    
                    // Pressure Section
                    HelpSection(
                        icon: AnyView(BarometerIcon(size: 28, color: AppColors.primary)),
                        title: "Barometric Pressure",
                        description: "Fish are highly sensitive to pressure changes. Stable pressure usually means better fishing. Rapidly changing pressure often leads to inactive fish.",
                        tableData: [
                            ("755-765 mmHg", "Ideal", "Stable conditions, fish feed normally"),
                            ("745-755 mmHg", "Good", "Slightly low but still productive"),
                            ("765-775 mmHg", "Good", "Slightly high, fish may go deeper"),
                            ("Below 745 mmHg", "Poor", "Low pressure, fish become inactive"),
                            ("Above 775 mmHg", "Poor", "High pressure can slow fish activity")
                        ]
                    )
                    
                    // Cloudiness Section
                    HelpSection(
                        icon: AnyView(CloudIcon(size: 28, color: AppColors.primary)),
                        title: "Weather Conditions",
                        description: "Light conditions affect how fish behave. Under ice, diffused light from cloudy skies often provides ideal conditions.",
                        tableData: [
                            ("Cloudy", "Best", "Diffused light doesn't spook fish"),
                            ("Overcast", "Good", "Consistent light levels"),
                            ("Sunny", "Moderate", "Bright light may make fish cautious"),
                            ("Snow", "Variable", "Reduces visibility, fish less active")
                        ]
                    )
                    
                    // Tips Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("General Tips")
                            .font(AppFonts.headline())
                            .foregroundColor(AppColors.textPrimary)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            TipRow(text: "Early morning and late afternoon are often the most productive times")
                            TipRow(text: "If conditions score low, try fishing deeper water")
                            TipRow(text: "Use smaller bait when fish are less active")
                            TipRow(text: "Keep notes about actual results to improve predictions")
                            TipRow(text: "Multiple factors combine - no single factor guarantees success")
                        }
                    }
                    .padding(16)
                    .cardStyle()
                    
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

struct HelpSection: View {
    let icon: AnyView
    let title: String
    let description: String
    let tableData: [(String, String, String)] // Value, Rating, Description
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 12) {
                icon
                    .frame(width: 32, height: 32)
                
                Text(title)
                    .font(AppFonts.headline())
                    .foregroundColor(AppColors.textPrimary)
            }
            
            Text(description)
                .font(AppFonts.body())
                .foregroundColor(AppColors.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            
            // Table
            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("Value")
                        .font(AppFonts.caption())
                        .foregroundColor(AppColors.textSecondary)
                        .frame(width: 100, alignment: .leading)
                    
                    Text("Rating")
                        .font(AppFonts.caption())
                        .foregroundColor(AppColors.textSecondary)
                        .frame(width: 60, alignment: .leading)
                    
                    Text("Notes")
                        .font(AppFonts.caption())
                        .foregroundColor(AppColors.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(AppColors.surfaceLight)
                
                // Rows
                ForEach(Array(tableData.enumerated()), id: \.0) { index, row in
                    HStack {
                        Text(row.0)
                            .font(AppFonts.small())
                            .foregroundColor(AppColors.textPrimary)
                            .frame(width: 100, alignment: .leading)
                        
                        Text(row.1)
                            .font(AppFonts.small())
                            .foregroundColor(ratingColor(row.1))
                            .frame(width: 60, alignment: .leading)
                        
                        Text(row.2)
                            .font(AppFonts.small())
                            .foregroundColor(AppColors.textSecondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .lineLimit(2)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(index % 2 == 0 ? Color.clear : AppColors.surfaceLight.opacity(0.3))
                }
            }
            .background(AppColors.surface)
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(AppColors.surfaceLight, lineWidth: 1)
            )
        }
        .padding(16)
        .cardStyle()
    }
    
    private func ratingColor(_ rating: String) -> Color {
        switch rating.lowercased() {
        case "optimal", "ideal", "best": return AppColors.success
        case "good": return AppColors.success.opacity(0.8)
        case "moderate", "variable": return AppColors.warning
        case "poor": return AppColors.error
        default: return AppColors.textSecondary
        }
    }
}

struct TipRow: View {
    let text: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Circle()
                .fill(AppColors.primary)
                .frame(width: 6, height: 6)
                .offset(y: 7)
            
            Text(text)
                .font(AppFonts.body())
                .foregroundColor(AppColors.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
