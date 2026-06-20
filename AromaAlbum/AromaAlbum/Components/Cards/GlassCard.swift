import SwiftUI

struct GlassCard<Content: View>: View {
    var padding: CGFloat = Spacing.l
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: Radius.xl)
                    .fill(Color.bgGlass)
                    .overlay(
                        RoundedRectangle(cornerRadius: Radius.xl)
                            .strokeBorder(
                                LinearGradient(
                                    colors: [Color.white.opacity(0.12), Color.white.opacity(0.04)],
                                    startPoint: .topLeading, endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
            )
            .cardShadow()
    }
}

#Preview {
    GlassCard {
        Text("气味相册").foregroundStyle(.white)
    }
    .padding()
    .background(Color.bgDeep)
}
