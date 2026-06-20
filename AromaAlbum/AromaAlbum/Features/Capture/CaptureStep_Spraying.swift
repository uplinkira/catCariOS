import SwiftUI

struct CaptureStepSpraying: View {
    var onAdvance: () -> Void
    @State private var progress: Double = 0
    @State private var spraying = false
    @State private var done = false

    var body: some View {
        VStack(spacing: Spacing.xl) {
            Spacer()

            Text(done ? "喷香完成 ✨" : spraying ? "正在喷香..." : "准备喷香")
                .font(.displayM)
                .foregroundStyle(Color.textPrimary)
                .contentTransition(.opacity)

            ZStack {
                // Progress ring
                Circle()
                    .stroke(Color.bgGlass, lineWidth: 8)
                    .frame(width: 180, height: 180)
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(Color.gradientGold, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                    .frame(width: 180, height: 180)
                    .rotationEffect(.degrees(-90))
                    .animation(.linear(duration: 0.1), value: progress)

                // Particle effect
                if spraying {
                    SprayParticleEffect(color: Color.scentOcean)
                        .frame(width: 140, height: 140)
                }

                VStack(spacing: 4) {
                    Text("\(Int(progress * 100))%")
                        .font(.displayL)
                        .foregroundStyle(Color.brandGold)
                        .contentTransition(.numericText())
                    Text("海岸黄昏").font(.captionM).foregroundStyle(Color.textMuted)
                }
            }

            if !spraying && !done {
                BrandButton(title: "开始喷香", isFullWidth: false) { startSpray() }
            } else if done {
                BrandButton(title: "保存记忆 →", isFullWidth: false) { onAdvance() }
                    .transition(.scale.combined(with: .opacity))
            }

            Spacer()
        }
        .animation(.spring(response: 0.4), value: done)
    }

    private func startSpray() {
        spraying = true
        Haptic.heavy()
        let steps = 20
        for i in 0...steps {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.12) {
                withAnimation { progress = Double(i) / Double(steps) }
                if i == steps {
                    Haptic.success()
                    withAnimation { done = true; spraying = false }
                }
            }
        }
    }
}
