import SwiftUI

struct LiveImageView: View {
    let imageName: String
    @State private var frameIndex = 0
    @State private var timer: Timer?

    private let frameCount = 3

    var body: some View {
        ZStack {
            if UIImage(named: imageName) != nil {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .opacity(frameIndex == 0 ? 1.0 : 0.85 + Double(frameIndex) * 0.05)
                    .animation(.easeInOut(duration: 0.3), value: frameIndex)
            } else {
                Rectangle()
                    .fill(Color.bgGlass)
                    .overlay(
                        Image(systemName: "livephoto")
                            .font(.system(size: 32))
                            .foregroundStyle(Color.brandGold.opacity(0.5))
                    )
            }
        }
        .onAppear {
            timer = Timer.scheduledTimer(withTimeInterval: 0.4, repeats: true) { _ in
                DispatchQueue.main.async { frameIndex = (frameIndex + 1) % frameCount }
            }
        }
        .onDisappear { timer?.invalidate() }
    }
}
