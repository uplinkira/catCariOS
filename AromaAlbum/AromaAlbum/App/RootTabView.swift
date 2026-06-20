import SwiftUI

struct RootTabView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $appState.selectedTab) {
                HomeView()
                    .tag(0)
                AlbumView()
                    .tag(1)
                Color.clear.tag(2)   // capture placeholder
                ScentsView()
                    .tag(3)
                MeView()
                    .tag(4)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            // Custom tab bar
            CustomTabBar(selectedTab: $appState.selectedTab) {
                appState.showCapture = true
            }
        }
        .sheet(isPresented: $appState.showCapture) {
            CaptureSheet()
                .environmentObject(appState)
        }
        .sheet(isPresented: $appState.showAICompanion) {
            AICompanionSheet()
                .environmentObject(appState)
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

private struct CustomTabBar: View {
    @Binding var selectedTab: Int
    var onCaptureTap: () -> Void

    private let items: [(icon: String, label: String, tag: Int)] = [
        ("house.fill", "首页", 0),
        ("photo.stack.fill", "相册", 1),
        ("", "", 2),
        ("testtube.2", "香水", 3),
        ("person.fill", "我的", 4),
    ]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(items, id: \.tag) { item in
                if item.tag == 2 {
                    // Center capture button
                    Button(action: { Haptic.heavy(); onCaptureTap() }) {
                        ZStack {
                            Circle()
                                .fill(Color.gradientGold)
                                .frame(width: 56, height: 56)
                                .goldGlow()
                            Image(systemName: "camera.aperture")
                                .font(.system(size: 22, weight: .medium))
                                .foregroundStyle(.black)
                        }
                        .offset(y: -16)
                    }
                    .buttonStyle(.plain)
                    .frame(maxWidth: .infinity)
                } else {
                    Button(action: {
                        Haptic.selection()
                        selectedTab = item.tag
                    }) {
                        VStack(spacing: 4) {
                            Image(systemName: item.icon)
                                .font(.system(size: 20))
                                .foregroundStyle(selectedTab == item.tag ? Color.brandGold : Color.textMuted)
                            Text(item.label)
                                .font(.captionS)
                                .foregroundStyle(selectedTab == item.tag ? Color.brandGold : Color.textMuted)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, Spacing.s)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(.bottom, 24)
        .background(
            Rectangle()
                .fill(Color.bgCard.opacity(0.95))
                .ignoresSafeArea()
                .overlay(Rectangle().frame(height: 0.5).foregroundStyle(Color.white.opacity(0.08)), alignment: .top)
        )
    }
}

#Preview {
    RootTabView().environmentObject(AppState())
}
