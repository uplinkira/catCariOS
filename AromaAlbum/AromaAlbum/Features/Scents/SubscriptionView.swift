import SwiftUI

struct SubscriptionView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedTier: SubscriptionTier = .annual

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: Spacing.xl) {
                    // Header
                    VStack(spacing: Spacing.m) {
                        ZStack {
                            Circle().fill(Color.gradientGold).frame(width: 64, height: 64).goldGlow()
                            Text("气").font(.displayL.bold()).foregroundStyle(.black)
                        }
                        Text("HaQimi 会员").font(.displayL).foregroundStyle(Color.textPrimary)
                        Text("解锁完整的智驾气味体验").font(.bodyM).foregroundStyle(Color.textSecondary)
                    }
                    .padding(.top, Spacing.xxl)

                    // Tier cards
                    VStack(spacing: Spacing.m) {
                        ForEach([SubscriptionTier.monthly, .season, .annual], id: \.self) { tier in
                            tierCard(tier)
                        }
                    }
                    .padding(.horizontal, Spacing.l)

                    // Features
                    GlassCard {
                        VStack(alignment: .leading, spacing: Spacing.m) {
                            Text("会员权益").font(.labelL).foregroundStyle(Color.textPrimary)
                            ForEach(selectedTier.features, id: \.self) { f in
                                HStack(spacing: Spacing.s) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(Color.brandGold)
                                    Text(f).font(.bodyM).foregroundStyle(Color.textSecondary)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, Spacing.l)

                    BrandButton(title: "立即开通 \(selectedTier.price)") {
                        Haptic.success()
                        dismiss()
                    }
                    .padding(.horizontal, Spacing.l)
                    .padding(.bottom, Spacing.xxl)
                }
            }
        }
    }

    private func tierCard(_ tier: SubscriptionTier) -> some View {
        Button(action: { Haptic.selection(); selectedTier = tier }) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(tier.rawValue).font(.labelL).foregroundStyle(Color.textPrimary)
                    Text(tier.price).font(.displayM).foregroundStyle(Color.brandGold)
                }
                Spacer()
                if tier == .annual {
                    Text("最优惠").font(.captionS).foregroundStyle(.black)
                        .padding(.horizontal, Spacing.s).padding(.vertical, 3)
                        .background(Color.brandGold).clipShape(Capsule())
                }
                Image(systemName: selectedTier == tier ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(selectedTier == tier ? Color.brandGold : Color.textMuted)
            }
            .padding(Spacing.l)
            .background(
                RoundedRectangle(cornerRadius: Radius.l)
                    .fill(Color.bgGlass)
                    .overlay(
                        RoundedRectangle(cornerRadius: Radius.l)
                            .strokeBorder(selectedTier == tier ? Color.brandGold : Color.white.opacity(0.1),
                                          lineWidth: selectedTier == tier ? 1.5 : 1)
                    )
            )
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.15), value: selectedTier)
    }
}

#Preview { SubscriptionView() }
