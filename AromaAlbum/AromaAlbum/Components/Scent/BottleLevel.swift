import SwiftUI

struct BottleLevel: View {
    let bottle: BottleSlot
    var showLabel = true

    var body: some View {
        VStack(spacing: Spacing.xs) {
            GeometryReader { geo in
                ZStack(alignment: .bottom) {
                    RoundedRectangle(cornerRadius: Radius.xs)
                        .fill(Color.bgCard)
                    RoundedRectangle(cornerRadius: Radius.xs)
                        .fill(bottle.family.rawValue.scentColor.opacity(0.6))
                        .frame(height: geo.size.height * bottle.level)
                        .animation(.spring(response: 0.8), value: bottle.level)
                }
            }
            .frame(width: 8, height: 40)

            if showLabel {
                Text(bottle.id)
                    .font(.captionS)
                    .foregroundStyle(Color.textMuted)
            }
        }
    }
}
