import SwiftUI

struct MemoryDetailScentSection: View {
    let memory: Memory

    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: Spacing.l) {
                HStack {
                    Text("气味配方").font(.labelL).foregroundStyle(Color.textPrimary)
                    Spacer()
                    ScentChip(label: memory.recipe.family.rawValue)
                }

                HStack(spacing: Spacing.xl) {
                    ScentRing(recipe: memory.recipe, size: 96)

                    VStack(alignment: .leading, spacing: Spacing.xs) {
                        Text(memory.recipe.name)
                            .font(.displayM)
                            .foregroundStyle(Color.textPrimary)
                        Text("持续 \(memory.recipe.durationMinutes) 分钟")
                            .font(.captionM)
                            .foregroundStyle(Color.textMuted)
                        HStack(spacing: 4) {
                            ForEach(0..<5) { i in
                                Rectangle()
                                    .fill(i < Int(memory.recipe.intensity * 5) ? Color.brandGold : Color.bgCard)
                                    .frame(width: 16, height: 4)
                                    .clipShape(Capsule())
                            }
                            Text("浓度").font(.captionS).foregroundStyle(Color.textMuted)
                        }
                    }
                }

                Divider().background(Color.white.opacity(0.08))

                ScentTimeline(
                    topNotes: memory.recipe.topNotes,
                    middleNotes: memory.recipe.middleNotes,
                    baseNotes: memory.recipe.baseNotes
                )
            }
        }
    }
}
