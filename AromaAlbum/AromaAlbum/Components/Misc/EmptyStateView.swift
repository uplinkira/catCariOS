import SwiftUI

struct EmptyStateView: View {
    let icon: String
    let title: String
    let subtitle: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: Spacing.xl) {
            Image(systemName: icon)
                .font(.system(size: 52, weight: .ultraLight))
                .foregroundStyle(Color.brandGold.opacity(0.5))

            VStack(spacing: Spacing.s) {
                Text(title)
                    .font(.displayM)
                    .foregroundStyle(Color.textPrimary)
                Text(subtitle)
                    .font(.bodyM)
                    .foregroundStyle(Color.textSecondary)
                    .multilineTextAlignment(.center)
            }

            if let actionTitle, let action {
                BrandButton(title: actionTitle, isFullWidth: false, action: action)
            }
        }
        .padding(Spacing.xxl)
    }
}
