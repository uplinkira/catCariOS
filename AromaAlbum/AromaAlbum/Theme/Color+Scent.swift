import SwiftUI

extension Color {
    // MARK: - Scent family palette
    static let scentOcean    = Color(hex: 0x3B82C4)   // 海洋 Aquatic
    static let scentCitrus   = Color(hex: 0xF59E42)   // 柑橘 Citrus
    static let scentFloral   = Color(hex: 0xE879A8)   // 花香 Floral
    static let scentWoody    = Color(hex: 0x8B6B3D)   // 木质 Woody
    static let scentOriental = Color(hex: 0x9B59B6)   // 东方 Oriental
    static let scentAromatic = Color(hex: 0x6DB89A)   // 草本 Aromatic
    static let scentFruity   = Color(hex: 0xFF6B6B)   // 果香 Fruity
    static let scentGourmand = Color(hex: 0xE8A87C)   // 美食 Gourmand
}

extension String {
    var scentColor: Color {
        switch self {
        case "海洋", "Aquatic":  return .scentOcean
        case "柑橘", "Citrus":   return .scentCitrus
        case "花香", "Floral":   return .scentFloral
        case "木质", "Woody":    return .scentWoody
        case "东方", "Oriental": return .scentOriental
        case "草本", "Aromatic": return .scentAromatic
        case "果香", "Fruity":   return .scentFruity
        case "美食", "Gourmand": return .scentGourmand
        default:                 return .brandGold
        }
    }
}
