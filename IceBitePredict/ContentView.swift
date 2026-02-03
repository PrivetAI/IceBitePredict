import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            InputView()
                .tabItem {
                    VStack {
                        FishTabIcon()
                        Text("Predict")
                    }
                }
                .tag(0)
            
            HistoryView()
                .tabItem {
                    VStack {
                        HistoryTabIcon()
                        Text("History")
                    }
                }
                .tag(1)
            
            HelpView()
                .tabItem {
                    VStack {
                        HelpTabIcon()
                        Text("Guide")
                    }
                }
                .tag(2)
        }
        .accentColor(AppColors.primary)
    }
}

// Custom tab icons as images  
struct FishTabIcon: View {
    var body: some View {
        Image(uiImage: createFishImage())
            .renderingMode(.template)
    }
    
    private func createFishImage() -> UIImage {
        let size = CGSize(width: 24, height: 24)
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { context in
            let ctx = context.cgContext
            ctx.setFillColor(UIColor.white.cgColor)
            
            // Fish body - ellipse
            let bodyRect = CGRect(x: 4, y: 8, width: 14, height: 8)
            ctx.fillEllipse(in: bodyRect)
            
            // Tail - triangle
            ctx.move(to: CGPoint(x: 4, y: 12))
            ctx.addLine(to: CGPoint(x: 0, y: 8))
            ctx.addLine(to: CGPoint(x: 0, y: 16))
            ctx.closePath()
            ctx.fillPath()
            
            // Eye
            ctx.setFillColor(UIColor(red: 0.051, green: 0.106, blue: 0.165, alpha: 1.0).cgColor)
            ctx.fillEllipse(in: CGRect(x: 14, y: 10, width: 3, height: 3))
        }
    }
}

struct HistoryTabIcon: View {
    var body: some View {
        Image(uiImage: createHistoryImage())
            .renderingMode(.template)
    }
    
    private func createHistoryImage() -> UIImage {
        let size = CGSize(width: 24, height: 24)
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { context in
            let ctx = context.cgContext
            ctx.setStrokeColor(UIColor.white.cgColor)
            ctx.setLineWidth(2)
            
            // Clock circle
            ctx.strokeEllipse(in: CGRect(x: 3, y: 3, width: 18, height: 18))
            
            // Clock hands
            ctx.move(to: CGPoint(x: 12, y: 12))
            ctx.addLine(to: CGPoint(x: 12, y: 7))
            ctx.strokePath()
            
            ctx.move(to: CGPoint(x: 12, y: 12))
            ctx.addLine(to: CGPoint(x: 16, y: 12))
            ctx.strokePath()
        }
    }
}

struct HelpTabIcon: View {
    var body: some View {
        Image(uiImage: createHelpImage())
            .renderingMode(.template)
    }
    
    private func createHelpImage() -> UIImage {
        let size = CGSize(width: 24, height: 24)
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { context in
            let ctx = context.cgContext
            ctx.setStrokeColor(UIColor.white.cgColor)
            ctx.setLineWidth(2)
            
            // Circle
            ctx.strokeEllipse(in: CGRect(x: 3, y: 3, width: 18, height: 18))
            
            // Question mark
            ctx.setFillColor(UIColor.white.cgColor)
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.alignment = .center
            
            let attrs: [NSAttributedString.Key: Any] = [
                .font: UIFont.boldSystemFont(ofSize: 14),
                .foregroundColor: UIColor.white,
                .paragraphStyle: paragraphStyle
            ]
            
            let string = "?"
            string.draw(with: CGRect(x: 0, y: 5, width: 24, height: 20), options: .usesLineFragmentOrigin, attributes: attrs, context: nil)
        }
    }
}
