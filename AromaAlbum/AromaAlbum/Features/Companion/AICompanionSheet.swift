import SwiftUI

struct AICompanionSheet: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var messages: [ChatMessage] = ChatMessage.mockConversation
    @State private var inputText = ""
    @State private var isThinking = false

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()
            VStack(spacing: 0) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("HaQimi AI").font(.displayM).foregroundStyle(Color.textPrimary)
                        Text("智驾气味伙伴").font(.captionM).foregroundStyle(Color.textMuted)
                    }
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 24))
                            .foregroundStyle(Color.textMuted)
                    }
                }
                .padding(.horizontal, Spacing.l)
                .padding(.vertical, Spacing.l)

                Divider().background(Color.white.opacity(0.08))

                CompanionMessageList(messages: messages, isThinking: isThinking)

                // Input
                HStack(spacing: Spacing.m) {
                    TextField("问 HaQimi 任何问题...", text: $inputText, axis: .vertical)
                        .foregroundStyle(Color.textPrimary)
                        .tint(Color.brandGold)
                        .padding(Spacing.m)
                        .background(Color.bgGlass)
                        .clipShape(RoundedRectangle(cornerRadius: Radius.l))

                    Button(action: sendMessage) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 32))
                            .foregroundStyle(inputText.isEmpty ? Color.textMuted : Color.brandGold)
                    }
                    .disabled(inputText.isEmpty)
                }
                .padding(Spacing.l)
            }
        }
    }

    private func sendMessage() {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        inputText = ""
        Haptic.light()

        let userMsg = ChatMessage(text: text, isUser: true, timestamp: .now)
        withAnimation { messages.append(userMsg) }

        isThinking = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isThinking = false
            let reply = ChatMessage(
                text: "正在分析您的驾驶状态和心情 🌊\n\n为您推荐「海岸黄昏」配方，前调海盐，中调雪松，适合当前的行驶场景。要立即喷香吗？",
                isUser: false,
                timestamp: .now
            )
            withAnimation { messages.append(reply) }
        }
    }
}
