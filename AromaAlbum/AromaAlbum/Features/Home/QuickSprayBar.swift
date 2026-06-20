import SwiftUI

struct QuickSprayBar: View {
    @EnvironmentObject var appState: AppState
    @State private var showSprayFeedback = false
    @State private var sprayedName = ""

    private let quickScents = ["海洋", "柑橘", "花香", "木质"]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            HStack {
                Text("快速喷香").font(.displayM).foregroundStyle(Color.textPrimary)
                Spacer()
                GhostButton(title: "自定义", icon: "slider.horizontal.3") {
                    appState.showAICompanion = true
                }
            }
            .padding(.horizontal, Spacing.l)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Spacing.m) {
                    Spacer(minLength: Spacing.l)
                    ForEach(quickScents, id: \.self) { name in
                        quickSprayButton(name)
                    }
                    Spacer(minLength: Spacing.l)
                }
            }
        }
        .overlay(alignment: .top) {
            if showSprayFeedback {
                Text("✨ 正在喷香「\(sprayedName)」")
                    .font(.labelM)
                    .foregroundStyle(Color.brandGold)
                    .padding(.horizontal, Spacing.l)
                    .padding(.vertical, Spacing.s)
                    .background(Color.bgCard)
                    .clipShape(Capsule())
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .offset(y: -40)
            }
        }
        .animation(.spring(response: 0.4), value: showSprayFeedback)
    }

    private func quickSprayButton(_ name: String) -> some View {
        Button(action: {
            Haptic.success()
            sprayedName = name
            withAnimation { showSprayFeedback = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation { showSprayFeedback = false }
            }
        }) {
            VStack(spacing: Spacing.xs) {
                ZStack {
                    Circle()
                        .fill(name.scentColor.opacity(0.15))
                        .frame(width: 56, height: 56)
                    Text(name.scentColor == .scentOcean ? "🌊" :
                         name.scentColor == .scentCitrus ? "🍋" :
                         name.scentColor == .scentFloral ? "🌸" : "🌲")
                        .font(.title2)
                }
                Text(name)
                    .font(.captionM)
                    .foregroundStyle(Color.textSecondary)
            }
        }
        .buttonStyle(.plain)
    }
}
