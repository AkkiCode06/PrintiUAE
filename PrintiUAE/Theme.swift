import SwiftUI

enum Theme {
    static let primary = Color("PrimaryGold", bundle: nil) // We will fallback to a hardcoded color if asset is missing
    static let background = Color.black
    static let secondaryBackground = Color(white: 0.1)
    static let text = Color.white
    static let secondaryText = Color.gray
    
    // Fallback colors for code-only setup
    static let gold = Color(red: 212/255, green: 175/255, blue: 55/255) // Classic Gold
    
    struct Typography {
        static let title = Font.system(size: 32, weight: .bold, design: .serif)
        static let subtitle = Font.system(size: 20, weight: .semibold, design: .default)
        static let body = Font.system(size: 16, weight: .regular, design: .default)
        static let button = Font.system(size: 18, weight: .bold, design: .default)
    }
}

extension View {
    func primaryButtonStyle() -> some View {
        self
            .font(Theme.Typography.button)
            .foregroundColor(.black)
            .padding()
            .frame(maxWidth: .infinity)
            .background(Theme.gold)
            .cornerRadius(12)
            .shadow(color: Theme.gold.opacity(0.3), radius: 10, x: 0, y: 5)
    }
}
