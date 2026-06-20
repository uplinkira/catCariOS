import SwiftUI

struct ShadowStyle {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}

extension ShadowStyle {
    static let cardFloat = ShadowStyle(color: .black.opacity(0.5), radius: 20, x: 0, y: 8)
    static let goldGlow  = ShadowStyle(color: Color.brandGold.opacity(0.4), radius: 16, x: 0, y: 0)
    static let subtle    = ShadowStyle(color: .black.opacity(0.3), radius: 8, x: 0, y: 4)
}

extension View {
    func cardShadow() -> some View {
        shadow(color: ShadowStyle.cardFloat.color, radius: ShadowStyle.cardFloat.radius,
               x: ShadowStyle.cardFloat.x, y: ShadowStyle.cardFloat.y)
    }
    func goldGlow() -> some View {
        shadow(color: ShadowStyle.goldGlow.color, radius: ShadowStyle.goldGlow.radius,
               x: ShadowStyle.goldGlow.x, y: ShadowStyle.goldGlow.y)
    }
}
