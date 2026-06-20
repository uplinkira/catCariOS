import SwiftUI

struct ChatBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack(alignment: .bottom, spacing: Spacing.s) {
            if !message.isUser {
                Circle()
                    .fill(Color.gradientGold)
                    .frame(width: 28, height: 28)
                    .overlay(Text("气").font(.captionS).foregroundStyle(.black))
            }

            Text(message.text)
                .font(.bodyM)
                .foregroundStyle(message.isUser ? Color.black : Color.textPrimary)
                .padding(.horizontal, Spacing.m)
                .padding(.vertical, Spacing.s)
                .background(
                    message.isUser
                        ? AnyShapeStyle(Color.gradientGold)
                        : AnyShapeStyle(Color.bgGlass)
                )
                .clipShape(
                    RoundedRectangle(cornerRadius: Radius.l)
                )
                .frame(maxWidth: 280,
                       alignment: message.isUser ? .trailing : .leading)

            if message.isUser { Spacer() }
        }
        .frame(maxWidth: .infinity, alignment: message.isUser ? .trailing : .leading)
        .padding(.horizontal, Spacing.l)
    }
}
