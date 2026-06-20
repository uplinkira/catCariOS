import SwiftUI

struct MemoryDetailView: View {
    let memory: Memory
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Hero image
                    ZStack(alignment: .topLeading) {
                        if memory.isLivePhoto {
                            LiveImageView(imageName: memory.imageName)
                                .frame(height: 340)
                                .clipped()
                        } else {
                            HeroBanner(imageName: memory.imageName, height: 340)
                        }

                        // Close + share
                        HStack {
                            Button(action: { dismiss() }) {
                                Image(systemName: "xmark")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundStyle(.white)
                                    .padding(10)
                                    .background(Color.black.opacity(0.4))
                                    .clipShape(Circle())
                            }
                            Spacer()
                            QRShareSheet(memory: memory)
                        }
                        .padding(.horizontal, Spacing.l)
                        .padding(.top, 56)
                    }

                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        // Title block
                        VStack(alignment: .leading, spacing: Spacing.s) {
                            HStack {
                                Text(memory.emotion.emoji + " " + memory.emotion.rawValue)
                                    .font(.captionM)
                                    .foregroundStyle(Color.textSecondary)
                                    .padding(.horizontal, Spacing.m)
                                    .padding(.vertical, 4)
                                    .background(Color.bgGlass)
                                    .clipShape(Capsule())
                                Spacer()
                                Text(memory.date, style: .date)
                                    .font(.captionM)
                                    .foregroundStyle(Color.textMuted)
                            }

                            Text(memory.title)
                                .font(.displayXL)
                                .foregroundStyle(Color.textPrimary)
                            Text(memory.subtitle)
                                .font(.bodyM)
                                .foregroundStyle(Color.textSecondary)

                            HStack(spacing: Spacing.s) {
                                Image(systemName: "location.fill").font(.captionM).foregroundStyle(Color.brandGold)
                                Text(memory.locationName).font(.captionM).foregroundStyle(Color.textSecondary)
                                Spacer()
                                Image(systemName: "road.lanes").font(.captionM).foregroundStyle(Color.textMuted)
                                Text("\(Int(memory.kmDriven)) km").font(.captionM).foregroundStyle(Color.textMuted)
                            }
                        }

                        // Scent section
                        MemoryDetailScentSection(memory: memory)

                        // Actions
                        MemoryDetailActionsBar(memory: memory)
                    }
                    .padding(Spacing.l)
                    .padding(.bottom, 40)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
    }
}

#Preview {
    MemoryDetailView(memory: Memory.mockAll[0]).environmentObject(AppState())
}
