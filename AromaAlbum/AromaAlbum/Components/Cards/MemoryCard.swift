import SwiftUI

struct MemoryCard: View {
    let memory: Memory
    var isLarge = false

    private var cardHeight: CGFloat { isLarge ? 260 : 200 }

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Background image / gradient placeholder
            Group {
                if UIImage(named: memory.imageName) != nil {
                    Image(memory.imageName)
                        .resizable()
                        .scaledToFill()
                } else {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                colors: [memory.recipe.family.rawValue.scentColor.opacity(0.6),
                                         Color.bgDeep],
                                startPoint: .topTrailing, endPoint: .bottomLeading
                            )
                        )
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: cardHeight)
            .clipped()

            // Gradient overlay
            LinearGradient(
                colors: [.clear, .black.opacity(0.8)],
                startPoint: .center, endPoint: .bottom
            )

            // Live badge
            if memory.isLivePhoto {
                VStack {
                    HStack {
                        Spacer()
                        Text("LIVE")
                            .font(.captionS)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 3)
                            .background(Color.white.opacity(0.25))
                            .clipShape(Capsule())
                            .padding(Spacing.s)
                    }
                    Spacer()
                }
            }

            // Bottom info
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: Spacing.xs) {
                    Text(memory.emotion.emoji).font(.captionM)
                    Text(memory.recipe.family.rawValue)
                        .font(.captionS)
                        .foregroundStyle(memory.recipe.family.rawValue.scentColor)
                }
                Text(memory.title)
                    .font(isLarge ? .displayM : .labelL)
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text(memory.subtitle)
                    .font(.captionM)
                    .foregroundStyle(Color.textSecondary)
            }
            .padding(Spacing.m)
        }
        .clipShape(RoundedRectangle(cornerRadius: Radius.l))
        .cardShadow()
    }
}

#Preview {
    MemoryCard(memory: Memory.mockAll[0], isLarge: true)
        .padding()
        .background(Color.bgDeep)
}
