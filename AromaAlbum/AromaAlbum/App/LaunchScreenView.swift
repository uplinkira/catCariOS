import SwiftUI

struct LaunchScreenView: View {
    @State private var opacity = 0.0
    @State private var scale: CGFloat = 0.85

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()

            VStack(spacing: Spacing.xl) {
                // Brand mark
                ZStack {
                    Circle()
                        .fill(Color.gradientGold)
                        .frame(width: 80, height: 80)
                        .goldGlow()
                    Text("气")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                        .foregroundStyle(.black)
                }

                VStack(spacing: Spacing.s) {
                    Text("HaQimi")
                        .font(.system(size: 14, weight: .medium, design: .monospaced))
                        .foregroundStyle(Color.brandGold)
                        .tracking(4)

                    Text("智驾气味相册")
                        .font(.displayM)
                        .foregroundStyle(Color.textPrimary)

                    Text("Drive, Live, Perfume.")
                        .font(.captionM)
                        .foregroundStyle(Color.textMuted)
                        .tracking(1.5)
                }
            }
            .opacity(opacity)
            .scaleEffect(scale)
        }
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7)) {
                opacity = 1
                scale = 1
            }
        }
    }
}

#Preview { LaunchScreenView() }
