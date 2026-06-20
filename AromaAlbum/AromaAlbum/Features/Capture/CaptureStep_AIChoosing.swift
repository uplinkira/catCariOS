import SwiftUI

struct CaptureStepAIChoosing: View {
    var onAdvance: () -> Void
    @State private var phase = 0
    @State private var chosen = false

    private let analysisSteps = [
        "🌊 识别驾驶场景...",
        "🌡 感知当前情绪...",
        "🧪 匹配最优香调...",
        "✨ 调配专属配方..."
    ]

    var body: some View {
        VStack(spacing: Spacing.xl) {
            Spacer()

            if !chosen {
                VStack(spacing: Spacing.xxl) {
                    ZStack {
                        ForEach(0..<3) { i in
                            Circle()
                                .stroke(Color.brandGold.opacity(0.2 - Double(i) * 0.05), lineWidth: 1)
                                .frame(width: CGFloat(80 + i * 40), height: CGFloat(80 + i * 40))
                                .scaleEffect(phase > i ? 1.1 : 1)
                                .animation(.easeInOut(duration: 1).repeatForever(), value: phase)
                        }
                        Image(systemName: "brain.head.profile")
                            .font(.system(size: 36))
                            .foregroundStyle(Color.brandGold)
                    }

                    VStack(spacing: Spacing.m) {
                        Text("AI 正在分析")
                            .font(.displayM)
                            .foregroundStyle(Color.textPrimary)
                        Text(analysisSteps[min(phase, analysisSteps.count - 1)])
                            .font(.bodyM)
                            .foregroundStyle(Color.textSecondary)
                            .contentTransition(.opacity)
                            .animation(.easeInOut, value: phase)
                    }

                    LoadingDots()
                }
            } else {
                VStack(spacing: Spacing.xl) {
                    Text("✨ AI 推荐配方")
                        .font(.displayM)
                        .foregroundStyle(Color.textPrimary)

                    GlassCard {
                        VStack(alignment: .leading, spacing: Spacing.m) {
                            HStack {
                                Text("🌊").font(.displayL)
                                VStack(alignment: .leading) {
                                    Text("海岸黄昏").font(.displayM).foregroundStyle(Color.textPrimary)
                                    Text("系统根据滨海场景 + 平静情绪推荐").font(.captionM).foregroundStyle(Color.textSecondary)
                                }
                            }
                            ScentTimeline(topNotes: ["海盐","柠檬"], middleNotes: ["雪松"], baseNotes: ["琥珀"])
                        }
                    }
                    .padding(.horizontal)

                    BrandButton(title: "确认喷香 →") { onAdvance() }
                        .padding(.horizontal)
                }
                .transition(.scale(scale: 0.9).combined(with: .opacity))
            }

            Spacer()
        }
        .onAppear { runAnalysis() }
    }

    private func runAnalysis() {
        for i in 0..<4 {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.7) {
                withAnimation { phase = i }
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            Haptic.success()
            withAnimation(.spring(response: 0.5)) { chosen = true }
        }
    }
}
