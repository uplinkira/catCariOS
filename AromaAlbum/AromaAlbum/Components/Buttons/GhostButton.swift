import SwiftUI

struct GhostButton: View {
    let title: String
    var icon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: {
            Haptic.light()
            action()
        }) {
            HStack(spacing: Spacing.s) {
                if let icon { Image(systemName: icon).font(.labelM) }
                Text(title).font(.labelM)
            }
            .foregroundStyle(Color.brandGold)
            .padding(.vertical, 10)
            .padding(.horizontal, Spacing.l)
            .background(Color.brandGold.opacity(0.12))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.pill)
                    .strokeBorder(Color.brandGold.opacity(0.4), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: Radius.pill))
        }
        .buttonStyle(.plain)
    }
}
