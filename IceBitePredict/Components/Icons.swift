import SwiftUI

// MARK: - Custom Icons using SwiftUI Shapes

struct FishIcon: View {
    var size: CGFloat = 24
    var color: Color = AppColors.textPrimary
    
    var body: some View {
        ZStack {
            // Fish body
            Ellipse()
                .fill(color)
                .frame(width: size, height: size * 0.5)
            
            // Tail
            Triangle()
                .fill(color)
                .frame(width: size * 0.35, height: size * 0.4)
                .rotationEffect(.degrees(-90))
                .offset(x: -size * 0.45)
            
            // Eye
            Circle()
                .fill(AppColors.background)
                .frame(width: size * 0.12, height: size * 0.12)
                .offset(x: size * 0.25, y: -size * 0.05)
        }
        .frame(width: size, height: size)
    }
}

struct SunIcon: View {
    var size: CGFloat = 24
    var color: Color = Color.yellow
    
    var body: some View {
        ZStack {
            // Rays
            ForEach(0..<8) { i in
                Rectangle()
                    .fill(color)
                    .frame(width: size * 0.08, height: size * 0.25)
                    .offset(y: -size * 0.35)
                    .rotationEffect(.degrees(Double(i) * 45))
            }
            
            // Center circle
            Circle()
                .fill(color)
                .frame(width: size * 0.5, height: size * 0.5)
        }
        .frame(width: size, height: size)
    }
}

struct CloudIcon: View {
    var size: CGFloat = 24
    var color: Color = AppColors.textSecondary
    
    var body: some View {
        ZStack {
            // Main cloud shape using circles
            Circle()
                .fill(color)
                .frame(width: size * 0.5, height: size * 0.5)
                .offset(x: -size * 0.15, y: size * 0.05)
            
            Circle()
                .fill(color)
                .frame(width: size * 0.6, height: size * 0.6)
                .offset(x: size * 0.1)
            
            Circle()
                .fill(color)
                .frame(width: size * 0.45, height: size * 0.45)
                .offset(x: size * 0.3, y: size * 0.08)
            
            // Bottom rectangle to fill gaps
            RoundedRectangle(cornerRadius: 4)
                .fill(color)
                .frame(width: size * 0.7, height: size * 0.25)
                .offset(y: size * 0.15)
        }
        .frame(width: size, height: size)
    }
}

struct OvercastIcon: View {
    var size: CGFloat = 24
    var color: Color = AppColors.textSecondary
    
    var body: some View {
        ZStack {
            CloudIcon(size: size * 0.8, color: color.opacity(0.5))
                .offset(x: size * 0.1, y: -size * 0.1)
            
            CloudIcon(size: size * 0.9, color: color)
                .offset(x: -size * 0.05, y: size * 0.1)
        }
        .frame(width: size, height: size)
    }
}

struct SnowIcon: View {
    var size: CGFloat = 24
    var color: Color = AppColors.textPrimary
    
    var body: some View {
        ZStack {
            // Cloud at top
            CloudIcon(size: size * 0.7, color: color.opacity(0.7))
                .offset(y: -size * 0.15)
            
            // Snowflakes
            ForEach(0..<3) { i in
                SnowflakeShape()
                    .stroke(color, lineWidth: 1.5)
                    .frame(width: size * 0.18, height: size * 0.18)
                    .offset(x: CGFloat(i - 1) * size * 0.25, y: size * 0.25)
            }
        }
        .frame(width: size, height: size)
    }
}

struct SnowflakeShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2
        
        for i in 0..<6 {
            let angle = Double(i) * 60 * .pi / 180
            let endPoint = CGPoint(
                x: center.x + radius * CGFloat(cos(angle)),
                y: center.y + radius * CGFloat(sin(angle))
            )
            path.move(to: center)
            path.addLine(to: endPoint)
        }
        
        return path
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

struct HistoryIcon: View {
    var size: CGFloat = 24
    var color: Color = AppColors.textPrimary
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(color, lineWidth: 2)
                .frame(width: size * 0.8, height: size * 0.8)
            
            // Clock hands
            Rectangle()
                .fill(color)
                .frame(width: 2, height: size * 0.25)
                .offset(y: -size * 0.1)
            
            Rectangle()
                .fill(color)
                .frame(width: 2, height: size * 0.18)
                .rotationEffect(.degrees(90))
                .offset(x: size * 0.08)
            
            // Arrow
            Triangle()
                .fill(color)
                .frame(width: size * 0.15, height: size * 0.12)
                .rotationEffect(.degrees(-30))
                .offset(x: -size * 0.35, y: -size * 0.2)
        }
        .frame(width: size, height: size)
    }
}

struct HelpIcon: View {
    var size: CGFloat = 24
    var color: Color = AppColors.textPrimary
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(color, lineWidth: 2)
                .frame(width: size * 0.85, height: size * 0.85)
            
            Text("?")
                .font(.system(size: size * 0.5, weight: .bold, design: .rounded))
                .foregroundColor(color)
        }
        .frame(width: size, height: size)
    }
}

struct ThermometerIcon: View {
    var size: CGFloat = 24
    var color: Color = AppColors.textPrimary
    
    var body: some View {
        ZStack {
            // Bulb at bottom
            Circle()
                .fill(color)
                .frame(width: size * 0.35, height: size * 0.35)
                .offset(y: size * 0.25)
            
            // Tube
            RoundedRectangle(cornerRadius: size * 0.1)
                .fill(color)
                .frame(width: size * 0.18, height: size * 0.6)
                .offset(y: -size * 0.1)
            
            // Inner fill
            RoundedRectangle(cornerRadius: size * 0.05)
                .fill(AppColors.error)
                .frame(width: size * 0.08, height: size * 0.35)
                .offset(y: size * 0.02)
            
            Circle()
                .fill(AppColors.error)
                .frame(width: size * 0.2, height: size * 0.2)
                .offset(y: size * 0.25)
        }
        .frame(width: size, height: size)
    }
}

struct BarometerIcon: View {
    var size: CGFloat = 24
    var color: Color = AppColors.textPrimary
    
    var body: some View {
        ZStack {
            // Outer circle
            Circle()
                .stroke(color, lineWidth: 2)
                .frame(width: size * 0.85, height: size * 0.85)
            
            // Dial marks
            ForEach(0..<5) { i in
                Rectangle()
                    .fill(color)
                    .frame(width: 2, height: size * 0.1)
                    .offset(y: -size * 0.32)
                    .rotationEffect(.degrees(Double(i) * 45 - 90))
            }
            
            // Needle
            Triangle()
                .fill(AppColors.primary)
                .frame(width: size * 0.08, height: size * 0.3)
                .offset(y: -size * 0.1)
                .rotationEffect(.degrees(30))
            
            // Center dot
            Circle()
                .fill(color)
                .frame(width: size * 0.12, height: size * 0.12)
        }
        .frame(width: size, height: size)
    }
}
