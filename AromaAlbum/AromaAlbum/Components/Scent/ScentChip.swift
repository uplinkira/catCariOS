import SwiftUI

struct ScentChip: View {
    let label: String
    var isActive = false
    var action: (() -> Void)? = nil

    private var color: Color { label.scentColor }

    var body: some View {
        Button(action: { action?(); Haptic.selection() }) {
            HStack(spacing: Spacing.xs) {
                Circle()
                    .fill(color)
                    .frame(width: 6, height: 6)
                Text(label)
                    .font(.captionM)
                    .foregroundStyle(isActive ? .black : Color.textSecondary)
            }
            .padding(.horizontal, Spacing.m)
            .padding(.vertical, 6)
            .background(isActive ? color : Color.bgGlass)
            .clipShape(Capsule())
            .overlay(Capsule().strokeBorder(isActive ? .clear : Color.white.opacity(0.1), lineWidth: 1))
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.15), value: isActive)
    }
}
