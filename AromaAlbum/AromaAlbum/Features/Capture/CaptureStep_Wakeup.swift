import SwiftUI

struct CaptureStepWakeup: View {
    @Binding var isListening: Bool
    var onAdvance: () -> Void

    var body: some View {
        VStack(spacing: Spacing.xxl) {
            Spacer()

            VStack(spacing: Spacing.m) {
                Text(isListening ? "正在聆听..." : "长按唤醒 HaQimi")
                    .font(.displayM)
                    .foregroundStyle(Color.textPrimary)
                Text(isListening ? "说出你的心情或让 AI 自动感知" : "或说\"HaQimi，帮我记录这一刻\"")
                    .font(.bodyM)
                    .foregroundStyle(Color.textSecondary)
                    .multilineTextAlignment(.center)
            }

            WakeOrb(isListening: isListening) {
                withAnimation { isListening = true }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    isListening = false
                    onAdvance()
                }
            }

            Text("HaQimi · 智驾气味相册")
                .font(.captionS)
                .foregroundStyle(Color.textMuted)
                .tracking(2)

            Spacer()
        }
        .padding()
    }
}
