import SwiftUI

extension Color {
    // MARK: - Background
    static let bgDeep     = Color(hex: 0x0A0A0F)   // 最深背景
    static let bgCard     = Color(hex: 0x13131A)   // 卡片底
    static let bgGlass    = Color(hex: 0x1C1C28)   // 玻璃层

    // MARK: - Brand
    static let brandGold  = Color(hex: 0xD4A853)   // 主金色
    static let brandAmber = Color(hex: 0xE8C17A)   // 浅金
    static let brandCream = Color(hex: 0xF5ECD7)   // 奶油白

    // MARK: - Text
    static let textPrimary   = Color(hex: 0xF0EBE1)
    static let textSecondary = Color(hex: 0x9B9487)
    static let textMuted     = Color(hex: 0x5C5650)

    // MARK: - Status
    static let statusOnline  = Color(hex: 0x4ADE80)
    static let statusWarning = Color(hex: 0xFBBF24)
    static let statusError   = Color(hex: 0xF87171)

    // MARK: - Gradient helpers
    static let gradientGold = LinearGradient(
        colors: [Color(hex: 0xD4A853), Color(hex: 0xA8743A)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let gradientNight = LinearGradient(
        colors: [Color(hex: 0x0A0A0F), Color(hex: 0x1A1525)],
        startPoint: .top, endPoint: .bottom
    )
    static let gradientCard = LinearGradient(
        colors: [Color(hex: 0x1C1C28).opacity(0.9), Color(hex: 0x0F0F18).opacity(0.95)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
}

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red:   Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8)  & 0xFF) / 255,
            blue:  Double( hex        & 0xFF) / 255,
            opacity: alpha
        )
    }
}
