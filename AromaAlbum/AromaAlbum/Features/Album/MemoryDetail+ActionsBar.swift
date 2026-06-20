import SwiftUI

struct MemoryDetailActionsBar: View {
    let memory: Memory
    @EnvironmentObject var appState: AppState
    @State private var replaying = false
    @State private var showReplayToast = false

    var body: some View {
        VStack(spacing: Spacing.m) {
            BrandButton(title: replaying ? "正在复现..." : "🌀 远程复现此刻", isLoading: replaying) {
                replay()
            }

            HStack(spacing: Spacing.m) {
                GhostButton(title: "编辑", icon: "pencil") {}
                GhostButton(title: "分享", icon: "square.and.arrow.up") {}
                GhostButton(title: "删除", icon: "trash") {}
            }
        }
        .overlay(alignment: .top) {
            if showReplayToast {
                Text("✨ 正在为你重现「\(memory.title)」的气味")
                    .font(.captionM)
                    .foregroundStyle(Color.textPrimary)
                    .padding(Spacing.m)
                    .background(Color.bgCard)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.m))
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .offset(y: -56)
            }
        }
        .animation(.spring(response: 0.35), value: showReplayToast)
    }

    private func replay() {
        replaying = true
        Haptic.success()
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            replaying = false
            withAnimation { showReplayToast = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                withAnimation { showReplayToast = false }
            }
        }
    }
}
