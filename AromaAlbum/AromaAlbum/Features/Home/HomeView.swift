import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Header with hero
                    HeroBanner(imageName: "Hero/Sky", height: 260) {
                        VStack(alignment: .leading, spacing: Spacing.s) {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("HaQimi")
                                        .font(.captionM)
                                        .foregroundStyle(Color.brandGold)
                                        .tracking(3)
                                    Text("智驾气味相册")
                                        .font(.displayL)
                                        .foregroundStyle(Color.textPrimary)
                                }
                                Spacer()
                                Button(action: { appState.showAICompanion = true }) {
                                    Image(systemName: "sparkles")
                                        .font(.system(size: 20))
                                        .foregroundStyle(Color.brandGold)
                                        .padding(10)
                                        .background(Color.bgGlass)
                                        .clipShape(Circle())
                                }
                            }
                        }
                        .padding(.horizontal, Spacing.l)
                        .padding(.bottom, Spacing.xl)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                    }

                    VStack(spacing: Spacing.xl) {
                        DeviceStatusCard()
                        CurrentMoodSection()
                        QuickSprayBar()
                        LatestMemoryStrip()
                    }
                    .padding(.top, Spacing.l)
                    .padding(.bottom, 100)
                }
            }
        }
    }
}

#Preview { HomeView().environmentObject(AppState()) }
