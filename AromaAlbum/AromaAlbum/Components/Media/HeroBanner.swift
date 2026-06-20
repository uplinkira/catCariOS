import SwiftUI

struct HeroBanner<Overlay: View>: View {
    var imageName: String = "Hero/Sunset"
    var height: CGFloat = 240
    @ViewBuilder var overlay: () -> Overlay

    var body: some View {
        ZStack {
            if UIImage(named: imageName) != nil {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: height)
                    .clipped()
            } else {
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: 0x1A0F2E), Color(hex: 0x0D1B2A), Color.bgDeep],
                            startPoint: .topLeading, endPoint: .bottomTrailing
                        )
                    )
                    .frame(maxWidth: .infinity)
                    .frame(height: height)
            }

            LinearGradient(
                colors: [.clear, Color.bgDeep.opacity(0.95)],
                startPoint: .center, endPoint: .bottom
            )

            overlay()
        }
        .frame(height: height)
    }
}

extension HeroBanner where Overlay == EmptyView {
    init(imageName: String = "Hero/Sunset", height: CGFloat = 240) {
        self.imageName = imageName
        self.height = height
        self.overlay = { EmptyView() }
    }
}
