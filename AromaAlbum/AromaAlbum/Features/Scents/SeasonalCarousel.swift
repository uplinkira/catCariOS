import SwiftUI

struct SeasonalCarousel: View {
    private let seasons = ["春", "夏", "秋", "冬", "全年"]
    @State private var selected = "全年"

    private var filtered: [LibraryScent] {
        LibraryScent.mockAll.filter { selected == "全年" || $0.season == selected || $0.season == "全年" }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            HStack {
                Text("当季推荐").font(.displayM).foregroundStyle(Color.textPrimary)
                Spacer()
                Text("2026 · 春").font(.captionM).foregroundStyle(Color.textMuted)
            }
            .padding(.horizontal, Spacing.l)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Spacing.s) {
                    Spacer(minLength: Spacing.l)
                    ForEach(seasons, id: \.self) { s in
                        ScentChip(label: s, isActive: selected == s, action: { selected = s })
                    }
                    Spacer(minLength: Spacing.l)
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Spacing.m) {
                    Spacer(minLength: Spacing.l)
                    ForEach(filtered) { scent in
                        GlassCard(padding: Spacing.m) {
                            VStack(alignment: .leading, spacing: Spacing.s) {
                                HStack {
                                    Text(scent.family.emoji).font(.title2)
                                    Spacer()
                                    if scent.isRecommended {
                                        Text("推荐")
                                            .font(.captionS)
                                            .foregroundStyle(.black)
                                            .padding(.horizontal, 6)
                                            .padding(.vertical, 2)
                                            .background(Color.brandGold)
                                            .clipShape(Capsule())
                                    }
                                }
                                Text(scent.name)
                                    .font(.labelL)
                                    .foregroundStyle(Color.textPrimary)
                                Text(scent.description)
                                    .font(.captionM)
                                    .foregroundStyle(Color.textSecondary)
                                    .lineLimit(2)
                                ScentChip(label: scent.family.rawValue)
                            }
                        }
                        .frame(width: 180)
                    }
                    Spacer(minLength: Spacing.l)
                }
            }
        }
        .animation(.spring(response: 0.35), value: selected)
    }
}
