import SwiftUI

struct ScentBottleCard: View {
    let bottle: BottleSlot
    var isSelected = false
    var onTap: (() -> Void)? = nil

    var body: some View {
        Button(action: { onTap?(); Haptic.selection() }) {
            VStack(spacing: Spacing.s) {
                ZStack(alignment: .bottom) {
                    // Bottle shape
                    RoundedRectangle(cornerRadius: Radius.m)
                        .fill(Color.bgCard)
                        .frame(width: 52, height: 80)
                        .overlay(
                            RoundedRectangle(cornerRadius: Radius.m)
                                .strokeBorder(
                                    isSelected ? Color.brandGold : Color.white.opacity(0.1),
                                    lineWidth: isSelected ? 1.5 : 1
                                )
                        )

                    // Fill level
                    RoundedRectangle(cornerRadius: Radius.m)
                        .fill(bottle.family.rawValue.scentColor.opacity(0.5))
                        .frame(width: 52, height: 80 * bottle.level)
                        .animation(.spring(response: 0.6), value: bottle.level)

                    // Low indicator
                    if bottle.level < 0.2 {
                        Image(systemName: "exclamationmark")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundStyle(Color.statusWarning)
                            .padding(.bottom, 6)
                    }
                }

                Text(bottle.id)
                    .font(.monoM)
                    .foregroundStyle(isSelected ? Color.brandGold : Color.textSecondary)

                Text("\(Int(bottle.level * 100))%")
                    .font(.captionS)
                    .foregroundStyle(bottle.level < 0.2 ? Color.statusWarning : Color.textMuted)
            }
        }
        .buttonStyle(.plain)
    }
}
