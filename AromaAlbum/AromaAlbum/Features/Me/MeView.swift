import SwiftUI

struct MeView: View {
    @EnvironmentObject var appState: AppState
    @State private var showSubscription = false
    @State private var showSettings = false
    @State private var showDevice = false

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: Spacing.xl) {
                    // Hero
                    HeroBanner(imageName: "Hero/Sky", height: 200) {
                        VStack {
                            Spacer()
                            ProfileHeader(user: appState.currentUser)
                                .padding(.bottom, Spacing.m)
                        }
                    }

                    // Stats
                    GlassCard {
                        HStack {
                            statBlock("\(appState.totalCards)", "气味卡片")
                            Divider().frame(height: 40).background(Color.white.opacity(0.1))
                            statBlock("\(Int(appState.totalKm))", "行驶公里")
                            Divider().frame(height: 40).background(Color.white.opacity(0.1))
                            statBlock(appState.currentUser.subscription?.tier.rawValue ?? "免费版", "会员")
                        }
                    }
                    .padding(.horizontal, Spacing.l)

                    // Menu
                    VStack(spacing: Spacing.s) {
                        menuItem("我的 HaQimi", icon: "cpu.fill", color: .brandGold) { showDevice = true }
                        menuItem("会员升级", icon: "crown.fill", color: .scentCitrus) { showSubscription = true }
                        menuItem("设置", icon: "gearshape.fill", color: .textSecondary) { showSettings = true }
                        menuItem("关于 HaQimi", icon: "info.circle.fill", color: .scentOcean) {}
                    }
                    .padding(.horizontal, Spacing.l)

                    // Brand footer
                    VStack(spacing: Spacing.s) {
                        Text("HaQimi · 智驾气味相册")
                            .font(.captionM)
                            .foregroundStyle(Color.textMuted)
                            .tracking(2)
                        Text("Drive, Live, Perfume. And it's life")
                            .font(.captionS)
                            .foregroundStyle(Color.textMuted.opacity(0.6))
                            .italic()
                    }
                    .padding(.bottom, 100)
                }
            }
        }
        .sheet(isPresented: $showSubscription) { SubscriptionView() }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .sheet(isPresented: $showDevice) {
            DeviceManageView().environmentObject(appState)
        }
    }

    private func statBlock(_ value: String, _ label: String) -> some View {
        VStack(spacing: 4) {
            Text(value).font(.displayM).foregroundStyle(Color.brandGold)
            Text(label).font(.captionM).foregroundStyle(Color.textMuted)
        }
        .frame(maxWidth: .infinity)
    }

    private func menuItem(_ title: String, icon: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: { Haptic.light(); action() }) {
            HStack(spacing: Spacing.m) {
                Image(systemName: icon)
                    .foregroundStyle(color)
                    .frame(width: 32)
                Text(title).font(.bodyL).foregroundStyle(Color.textPrimary)
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(Color.textMuted).font(.captionM)
            }
            .padding(Spacing.l)
            .background(Color.bgGlass)
            .clipShape(RoundedRectangle(cornerRadius: Radius.l))
        }
        .buttonStyle(.plain)
    }
}

#Preview { MeView().environmentObject(AppState()) }
