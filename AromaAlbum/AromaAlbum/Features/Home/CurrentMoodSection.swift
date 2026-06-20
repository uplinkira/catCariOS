import SwiftUI

struct CurrentMoodSection: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedFamily: ScentFamily? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            sectionHeader("当前心情", subtitle: "AI 为你推荐")
                .padding(.horizontal, Spacing.l)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Spacing.s) {
                    Spacer(minLength: Spacing.l)
                    ForEach(ScentFamily.allCases, id: \.self) { family in
                        ScentChip(
                            label: family.rawValue,
                            isActive: selectedFamily == family,
                            action: { selectedFamily = selectedFamily == family ? nil : family }
                        )
                    }
                    Spacer(minLength: Spacing.l)
                }
            }

            if let family = selectedFamily {
                GlassCard {
                    HStack {
                        Text(family.emoji).font(.displayL)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(family.rawValue).font(.labelL).foregroundStyle(Color.textPrimary)
                            Text(family.description).font(.captionM).foregroundStyle(Color.textSecondary)
                        }
                        Spacer()
                        GhostButton(title: "快速喷") {
                            appState.showCapture = true
                        }
                    }
                }
                .padding(.horizontal, Spacing.l)
                .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .animation(.spring(response: 0.4), value: selectedFamily)
    }

    private func sectionHeader(_ title: String, subtitle: String) -> some View {
        HStack {
            Text(title).font(.displayM).foregroundStyle(Color.textPrimary)
            Text("·").foregroundStyle(Color.textMuted)
            Text(subtitle).font(.bodyM).foregroundStyle(Color.textSecondary)
            Spacer()
        }
    }
}
