import SwiftUI

struct AboutView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bgDeep.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: Spacing.xxl) {
                        // Brand mark
                        VStack(spacing: Spacing.l) {
                            ZStack {
                                Circle().fill(Color.gradientGold).frame(width: 100, height: 100).goldGlow()
                                Text("气").font(.system(size: 52, weight: .bold)).foregroundStyle(.black)
                            }
                            VStack(spacing: Spacing.s) {
                                Text("HaQimi").font(.displayL).foregroundStyle(Color.textPrimary)
                                Text("智驾气味相册").font(.bodyL).foregroundStyle(Color.textSecondary)
                                Text("Version 0.1 · MVP Demo").font(.captionM).foregroundStyle(Color.textMuted)
                            }
                        }
                        .padding(.top, Spacing.xxl)

                        // Story
                        GlassCard {
                            VStack(alignment: .leading, spacing: Spacing.m) {
                                Text("我们的故事").font(.labelL).foregroundStyle(Color.textPrimary)
                                Text("气味是记忆最深处的钥匙。\n\n每一次驾驶，都是一段值得被记住的旅程。HaQimi 相信，当你下次闻到同样的香调，那段路途、那片风景、那种心情，都会鲜活地回来。\n\n我们正在用 AI 和精密的气味硬件，把你最珍贵的驾驶记忆封存在香气里。")
                                    .font(.bodyM)
                                    .foregroundStyle(Color.textSecondary)
                                    .lineSpacing(6)
                            }
                        }
                        .padding(.horizontal, Spacing.l)

                        Text("Drive, Live, Perfume. And it's life")
                            .font(.captionM)
                            .foregroundStyle(Color.textMuted)
                            .italic()
                            .padding(.bottom, 40)
                    }
                }
            }
            .navigationTitle("关于 HaQimi")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("关闭") { dismiss() }.foregroundStyle(Color.brandGold)
                }
            }
        }
    }
}
