import SwiftUI

struct ScentLibrarySection: View {
    @State private var filterFamily: ScentFamily? = nil

    private var items: [LibraryScent] {
        LibraryScent.mockAll.filter { filterFamily == nil || $0.family == filterFamily }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            HStack {
                Text("香调库").font(.displayM).foregroundStyle(Color.textPrimary)
                Spacer()
                Text("\(LibraryScent.mockAll.count) 款").font(.captionM).foregroundStyle(Color.textMuted)
            }
            .padding(.horizontal, Spacing.l)

            AlbumFilterBar(selected: $filterFamily)

            LazyVStack(spacing: Spacing.s) {
                ForEach(items) { scent in
                    HStack(spacing: Spacing.m) {
                        ZStack {
                            Circle()
                                .fill(scent.family.rawValue.scentColor.opacity(0.15))
                                .frame(width: 48, height: 48)
                            Text(scent.family.emoji).font(.title2)
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text(scent.name).font(.labelL).foregroundStyle(Color.textPrimary)
                            Text(scent.description).font(.captionM).foregroundStyle(Color.textSecondary).lineLimit(1)
                        }
                        Spacer()
                        GhostButton(title: "试香") {}
                    }
                    .padding(.horizontal, Spacing.l)
                }
            }
        }
    }
}
