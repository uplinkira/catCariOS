import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState
    @State private var currentPage = 0
    private let slides = OnboardingSlideModel.all

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()

            TabView(selection: $currentPage) {
                ForEach(slides.indices, id: \.self) { i in
                    OnboardingSlideView(slide: slides[i]).tag(i)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .ignoresSafeArea()

            VStack {
                // Brand
                HStack {
                    Text("HaQimi")
                        .font(.captionM)
                        .foregroundStyle(Color.brandGold)
                        .tracking(3)
                    Spacer()
                    Button(action: complete) {
                        Text("跳过")
                            .font(.labelM)
                            .foregroundStyle(Color.textMuted)
                    }
                }
                .padding(.horizontal, Spacing.l)
                .padding(.top, 56)

                Spacer()

                // Bottom controls
                VStack(spacing: Spacing.xl) {
                    // Dots
                    HStack(spacing: Spacing.s) {
                        ForEach(slides.indices, id: \.self) { i in
                            Capsule()
                                .fill(i == currentPage ? Color.brandGold : Color.white.opacity(0.3))
                                .frame(width: i == currentPage ? 24 : 8, height: 8)
                                .animation(.spring(response: 0.3), value: currentPage)
                        }
                    }

                    if currentPage < slides.count - 1 {
                        BrandButton(title: "下一步") {
                            withAnimation { currentPage += 1 }
                        }
                        .padding(.horizontal, Spacing.l)
                    } else {
                        BrandButton(title: "开始体验") { complete() }
                            .padding(.horizontal, Spacing.l)
                    }
                }
                .padding(.bottom, 48)
            }
        }
    }

    private func complete() {
        Haptic.success()
        withAnimation { appState.hasCompletedOnboarding = true }
    }
}

#Preview { OnboardingView().environmentObject(AppState()) }
