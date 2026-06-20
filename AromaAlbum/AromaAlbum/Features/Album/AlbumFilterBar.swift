import SwiftUI

struct AlbumFilterBar: View {
    @Binding var selected: ScentFamily?

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.s) {
                Spacer(minLength: Spacing.l)
                ScentChip(label: "全部", isActive: selected == nil, action: { selected = nil })
                ForEach(ScentFamily.allCases, id: \.self) { f in
                    ScentChip(label: f.rawValue, isActive: selected == f, action: {
                        selected = selected == f ? nil : f
                    })
                }
                Spacer(minLength: Spacing.l)
            }
            .padding(.vertical, Spacing.xs)
        }
    }
}
