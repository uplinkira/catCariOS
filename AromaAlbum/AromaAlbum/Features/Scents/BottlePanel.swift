import SwiftUI

struct BottlePanel: View {
    @EnvironmentObject var appState: AppState
    @Binding var selectedBottle: BottleSlot?

    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: Spacing.l) {
                HStack {
                    Text("当前香水").font(.labelL).foregroundStyle(Color.textPrimary)
                    Spacer()
                    Text("\(appState.bottles.filter { $0.level < 0.2 }.count) 瓶需补充")
                        .font(.captionM)
                        .foregroundStyle(Color.statusWarning)
                }

                HStack(spacing: Spacing.l) {
                    ForEach(appState.bottles) { bottle in
                        ScentBottleCard(
                            bottle: bottle,
                            isSelected: selectedBottle?.id == bottle.id
                        ) {
                            selectedBottle = selectedBottle?.id == bottle.id ? nil : bottle
                        }
                    }
                }

                // Overall levels bar
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("总体库存").font(.captionM).foregroundStyle(Color.textMuted)
                    GeometryReader { geo in
                        HStack(spacing: 2) {
                            ForEach(appState.bottles) { bottle in
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(bottle.family.rawValue.scentColor.opacity(0.7))
                                    .frame(width: (geo.size.width - 10) / CGFloat(appState.bottles.count),
                                           height: 6)
                                    .opacity(bottle.level)
                            }
                        }
                    }
                    .frame(height: 6)
                }
            }
        }
        .padding(.horizontal, Spacing.l)
    }
}
