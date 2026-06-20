import SwiftUI

struct AlbumView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedFilter: ScentFamily? = nil
    @State private var selectedMemory: Memory? = nil
    @State private var searchText = ""

    private var filtered: [Memory] {
        appState.memories.filter { m in
            (selectedFilter == nil || m.recipe.family == selectedFilter) &&
            (searchText.isEmpty || m.title.contains(searchText) || m.locationName.contains(searchText))
        }
    }

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()
            VStack(spacing: 0) {
                // Nav bar
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("气味相册").font(.displayL).foregroundStyle(Color.textPrimary)
                        Text("\(appState.memories.count) 张记忆").font(.captionM).foregroundStyle(Color.textMuted)
                    }
                    Spacer()
                    HStack(spacing: Spacing.m) {
                        Button(action: {}) {
                            Image(systemName: "map").font(.system(size: 18))
                                .foregroundStyle(Color.textSecondary)
                        }
                        Button(action: { appState.showCapture = true }) {
                            Image(systemName: "plus.circle.fill").font(.system(size: 22))
                                .foregroundStyle(Color.brandGold)
                        }
                    }
                }
                .padding(.horizontal, Spacing.l)
                .padding(.top, 56)
                .padding(.bottom, Spacing.m)

                // Search
                HStack {
                    Image(systemName: "magnifyingglass").foregroundStyle(Color.textMuted)
                    TextField("搜索城市、香调...", text: $searchText)
                        .foregroundStyle(Color.textPrimary)
                        .tint(Color.brandGold)
                }
                .padding(Spacing.m)
                .background(Color.bgGlass)
                .clipShape(RoundedRectangle(cornerRadius: Radius.m))
                .padding(.horizontal, Spacing.l)
                .padding(.bottom, Spacing.s)

                AlbumFilterBar(selected: $selectedFilter)

                if filtered.isEmpty {
                    EmptyStateView(
                        icon: "photo.stack",
                        title: "还没有气味记忆",
                        subtitle: "开车时长按捕捉按钮\n让 HaQimi 记录这一刻",
                        actionTitle: "开始捕捉"
                    ) { appState.showCapture = true }
                    .frame(maxHeight: .infinity)
                } else {
                    ScrollView(showsIndicators: false) {
                        MasonryGrid(memories: filtered) { memory in
                            selectedMemory = memory
                        }
                        .padding(.horizontal, Spacing.m)
                        .padding(.bottom, 100)
                    }
                }
            }
        }
        .sheet(item: $selectedMemory) { memory in
            MemoryDetailView(memory: memory).environmentObject(appState)
        }
    }
}

private struct MasonryGrid: View {
    let memories: [Memory]
    var onTap: (Memory) -> Void

    var body: some View {
        let left  = memories.enumerated().filter { $0.offset % 2 == 0 }.map(\.element)
        let right = memories.enumerated().filter { $0.offset % 2 == 1 }.map(\.element)

        HStack(alignment: .top, spacing: Spacing.s) {
            column(left)
            column(right)
        }
    }

    private func column(_ items: [Memory]) -> some View {
        LazyVStack(spacing: Spacing.s) {
            ForEach(items) { memory in
                MemoryCard(memory: memory, isLarge: false)
                    .onTapGesture {
                        Haptic.light()
                        onTap(memory)
                    }
            }
        }
    }
}

#Preview { AlbumView().environmentObject(AppState()) }
