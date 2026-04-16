import SwiftUI

enum Theme
{
    static let primaryPurple = Color(hex: "522398")
    static let darkPurple = Color(hex: "3A1A6E")
    static let background = Color(hex: "FDF5EE")
    static let card = Color.white
    static let chipDefault = Color(hex: "F0F0F0")
    static let chipSelected = Color(hex: "DFF0F1")
    static let chipSelectedBorder = Color(hex: "B2E4E6")
    static let progressTrack = Color(hex: "E0E0E0")
    static let textPrimary = Color(hex: "1A1A1A")
    static let textSecondary = Color(hex: "6B6B6B")
    static let hydrationBlue = Color(hex: "19A8DB")
    static let success = Color(hex: "4CAF50")
    static let warning = Color(hex: "FF9800")
    static let danger = Color(hex: "F44336")
    static let botBubble = Color(hex: "848884")
}

extension Color
{
    init(hex: String)
    {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}
