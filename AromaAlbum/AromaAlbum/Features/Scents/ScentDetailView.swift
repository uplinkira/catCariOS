import SwiftUI

struct ScentDetailView: View {
    let bottle: BottleSlot

    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: Spacing.l) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(bottle.id + " · " + bottle.scentName)
                            .font(.displayM)
                            .foregroundStyle(Color.textPrimary)
                        Text(bottle.family.rawValue + " " + bottle.family.emoji)
                            .font(.captionM)
                            .foregroundStyle(bottle.family.rawValue.scentColor)
                    }
                    Spacer()
                    Text("\(Int(bottle.level * 100))%")
                        .font(.displayL)
                        .foregroundStyle(bottle.level < 0.2 ? Color.statusWarning : Color.brandGold)
                }

                // Level bar
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: Radius.xs)
                            .fill(Color.bgCard)
                            .frame(height: 8)
                        RoundedRectangle(cornerRadius: Radius.xs)
                            .fill(bottle.family.rawValue.scentColor.opacity(0.8))
                            .frame(width: geo.size.width * bottle.level, height: 8)
                            .animation(.spring(response: 0.8), value: bottle.level)
                    }
                }
                .frame(height: 8)

                HStack {
                    statLabel("使用次数", "\(bottle.totalUses) 次")
                    Spacer()
                    if let last = bottle.lastUsed {
                        statLabel("上次使用", last, style: .date)
                    }
                }

                ScentTimeline(topNotes: [bottle.notes.first ?? ""],
                              middleNotes: bottle.notes.count > 1 ? [bottle.notes[1]] : [],
                              baseNotes: bottle.notes.count > 2 ? [bottle.notes[2]] : [])

                if bottle.level < 0.2 {
                    BrandButton(title: "⚡ 立即补货") {}
                }
            }
        }
    }

    private func statLabel(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title).font(.captionS).foregroundStyle(Color.textMuted)
            Text(value).font(.labelM).foregroundStyle(Color.textSecondary)
        }
    }

    private func statLabel(_ title: String, _ date: Date, style: Text.DateStyle) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title).font(.captionS).foregroundStyle(Color.textMuted)
            Text(date, style: style).font(.labelM).foregroundStyle(Color.textSecondary)
        }
    }
}
