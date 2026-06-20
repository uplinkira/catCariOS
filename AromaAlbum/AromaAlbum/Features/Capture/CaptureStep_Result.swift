import SwiftUI

struct CaptureStepResult: View {
    let memory: Memory
    var onSave: () -> Void
    @State private var scale: CGFloat = 0.7
    @State private var opacity: Double = 0

    var body: some View {
        VStack(spacing: Spacing.xl) {
            Spacer()

            VStack(spacing: Spacing.m) {
                Text("🎉").font(.system(size: 52))
                Text("气味卡片已生成")
                    .font(.displayM)
                    .foregroundStyle(Color.textPrimary)
                Text("这段记忆已被永久保存")
                    .font(.bodyM)
                    .foregroundStyle(Color.textSecondary)
            }

            MemoryCard(memory: memory, isLarge: true)
                .frame(maxWidth: 300)
                .scaleEffect(scale)
                .opacity(opacity)
                .onAppear {
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                        scale = 1
                        opacity = 1
                    }
                }

            VStack(spacing: Spacing.m) {
                BrandButton(title: "保存到气味相册") {
                    Haptic.success()
                    onSave()
                }

                GhostButton(title: "分享给朋友", icon: "square.and.arrow.up") {
                    onSave()
                }
            }
            .padding(.horizontal)

            Spacer()
        }
        .padding()
    }
}
