import SwiftUI

struct BrandButton: View {
    let title: String
    var isFullWidth: Bool = true
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: {
            Haptic.medium()
            action()
        }) {
            HStack(spacing: Spacing.s) {
                if isLoading {
                    ProgressView().tint(.black).scaleEffect(0.8)
                }
                Text(title)
                    .font(.labelL)
                    .foregroundStyle(.black)
            }
            .frame(maxWidth: isFullWidth ? .infinity : nil)
            .padding(.vertical, 14)
            .padding(.horizontal, Spacing.xl)
            .background(Color.gradientGold)
            .clipShape(RoundedRectangle(cornerRadius: Radius.pill))
            .goldGlow()
        }
        .disabled(isLoading)
        .buttonStyle(.plain)
    }
}

#Preview {
    BrandButton(title: "立即喷香") {}
        .padding()
        .background(Color.bgDeep)
}
