import SwiftUI

struct CompanionMessageList: View {
    let messages: [ChatMessage]
    var isThinking: Bool

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView(showsIndicators: false) {
                LazyVStack(spacing: Spacing.m) {
                    ForEach(messages) { msg in
                        ChatBubble(message: msg)
                            .id(msg.id)
                            .transition(.move(edge: msg.isUser ? .trailing : .leading).combined(with: .opacity))
                    }
                    if isThinking {
                        HStack(alignment: .bottom, spacing: Spacing.s) {
                            Circle()
                                .fill(Color.gradientGold)
                                .frame(width: 28, height: 28)
                                .overlay(Text("气").font(.captionS).foregroundStyle(.black))
                            LoadingDots()
                                .padding(Spacing.m)
                                .background(Color.bgGlass)
                                .clipShape(RoundedRectangle(cornerRadius: Radius.l))
                            Spacer()
                        }
                        .padding(.horizontal, Spacing.l)
                        .transition(.opacity)
                    }
                }
                .padding(.vertical, Spacing.m)
            }
            .onChange(of: messages.count) { _, _ in
                withAnimation { proxy.scrollTo(messages.last?.id) }
            }
            .onChange(of: isThinking) { _, _ in
                withAnimation { proxy.scrollTo(messages.last?.id) }
            }
        }
        .animation(.spring(response: 0.4), value: messages.count)
        .animation(.easeInOut, value: isThinking)
    }
}
