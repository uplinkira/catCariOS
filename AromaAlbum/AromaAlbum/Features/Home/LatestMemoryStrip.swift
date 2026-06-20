import SwiftUI

struct LatestMemoryStrip: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedMemory: Memory? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            HStack {
                Text("最近记忆").font(.displayM).foregroundStyle(Color.textPrimary)
                Spacer()
                Button(action: { appState.selectedTab = 1 }) {
                    Text("全部 →")
                        .font(.labelM)
                        .foregroundStyle(Color.brandGold)
                }
            }
            .padding(.horizontal, Spacing.l)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Spacing.m) {
                    Spacer(minLength: Spacing.l)
                    ForEach(appState.memories.prefix(5)) { memory in
                        MemoryCard(memory: memory)
                            .frame(width: 200)
                            .onTapGesture {
                                Haptic.light()
                                selectedMemory = memory
                            }
                    }
                    Spacer(minLength: Spacing.l)
                }
            }
        }
        .sheet(item: $selectedMemory) { memory in
            MemoryDetailView(memory: memory)
                .environmentObject(appState)
        }
    }
}
