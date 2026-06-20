import SwiftUI

struct ScentRing: View {
    let recipe: ScentRecipe
    var size: CGFloat = 120

    private var segments: [(ScentFamily, Double)] {
        [(recipe.family, 1.0)]
    }

    var body: some View {
        ZStack {
            ForEach(Array(recipe.bottleRatios.sorted(by: { $0.key < $1.key }).enumerated()), id: \.offset) { idx, pair in
                let total = recipe.bottleRatios.values.reduce(0, +)
                let fraction = pair.value / max(total, 0.001)
                let start = recipe.bottleRatios.sorted(by: { $0.key < $1.key })
                    .prefix(idx).reduce(0.0) { $0 + $1.value / max(total, 0.001) }

                Circle()
                    .trim(from: start, to: start + fraction)
                    .stroke(
                        recipe.family.rawValue.scentColor.opacity(0.8),
                        style: StrokeStyle(lineWidth: size * 0.12, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
            }

            // Center
            VStack(spacing: 2) {
                Text(recipe.family.emoji)
                    .font(.system(size: size * 0.22))
                Text(recipe.family.rawValue)
                    .font(.captionS)
                    .foregroundStyle(Color.textSecondary)
            }
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    ScentRing(recipe: Memory.mockAll[0].recipe)
        .padding()
        .background(Color.bgDeep)
}
