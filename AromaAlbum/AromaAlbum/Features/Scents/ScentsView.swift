import SwiftUI

struct ScentsView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedBottle: BottleSlot? = nil

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: Spacing.xl) {
                    // Header
                    VStack(alignment: .leading, spacing: 4) {
                        Text("香水管理").font(.displayL).foregroundStyle(Color.textPrimary)
                        Text("HaQimi · 智驾气味相册").font(.captionM).foregroundStyle(Color.textMuted).tracking(2)
                    }
                    .padding(.horizontal, Spacing.l)
                    .padding(.top, 56)

                    BottlePanel(selectedBottle: $selectedBottle)

                    if let bottle = selectedBottle {
                        ScentDetailView(bottle: bottle)
                            .padding(.horizontal, Spacing.l)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }

                    SeasonalCarousel()

                    ScentLibrarySection()
                }
                .padding(.bottom, 100)
            }
        }
        .animation(.spring(response: 0.4), value: selectedBottle?.id)
    }
}

#Preview { ScentsView().environmentObject(AppState()) }
