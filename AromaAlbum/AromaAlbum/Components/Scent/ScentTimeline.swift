import SwiftUI

struct ScentTimeline: View {
    let topNotes: [String]
    let middleNotes: [String]
    let baseNotes: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            row(label: "前调", notes: topNotes, color: .scentCitrus, icon: "bolt.fill")
            row(label: "中调", notes: middleNotes, color: .scentFloral, icon: "heart.fill")
            row(label: "后调", notes: baseNotes, color: .scentWoody, icon: "leaf.fill")
        }
    }

    private func row(label: String, notes: [String], color: Color, icon: String) -> some View {
        HStack(alignment: .top, spacing: Spacing.m) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .font(.labelS)
                .frame(width: 16)

            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text(label)
                    .font(.captionM)
                    .foregroundStyle(Color.textMuted)
                HStack(spacing: Spacing.xs) {
                    ForEach(notes, id: \.self) { note in
                        Text(note)
                            .font(.labelS)
                            .foregroundStyle(Color.textPrimary)
                            .padding(.horizontal, Spacing.s)
                            .padding(.vertical, 3)
                            .background(color.opacity(0.15))
                            .clipShape(Capsule())
                    }
                }
            }
        }
    }
}
