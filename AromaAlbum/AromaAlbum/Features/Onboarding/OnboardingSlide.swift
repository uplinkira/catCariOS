import SwiftUI

struct OnboardingSlideModel: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let subtitle: String
    let accentColor: Color
    let bgImageName: String
}

extension OnboardingSlideModel {
    static let all: [OnboardingSlideModel] = [
        OnboardingSlideModel(
            icon: "brain.head.profile",
            title: "AI 智能感知",
            subtitle: "HaQimi 实时分析你的驾驶场景、速度和情绪，自动推荐最匹配的香调。",
            accentColor: .brandGold,
            bgImageName: "Hero/Sky"
        ),
        OnboardingSlideModel(
            icon: "camera.aperture",
            title: "捕捉气味记忆",
            subtitle: "长按唤醒，AI 即时拍摄 Live 画面并调香喷出，一键生成专属气味卡片。",
            accentColor: .scentOcean,
            bgImageName: "Hero/Sunset"
        ),
        OnboardingSlideModel(
            icon: "photo.stack.fill",
            title: "气味相册",
            subtitle: "每一张卡片都封存了那段路、那种心情。随时回顾，随时重现——嗅觉版的 Polaroid。",
            accentColor: .scentFloral,
            bgImageName: "Hero/Sky"
        ),
    ]
}

struct OnboardingSlideView: View {
    let slide: OnboardingSlideModel

    var body: some View {
        GeometryReader { geo in
        ZStack {
            HeroBanner(imageName: slide.bgImageName, height: geo.size.height)

            VStack(spacing: Spacing.xxl) {
                Spacer()
                ZStack {
                    Circle()
                        .fill(slide.accentColor.opacity(0.2))
                        .frame(width: 120, height: 120)
                    Image(systemName: slide.icon)
                        .font(.system(size: 52, weight: .ultraLight))
                        .foregroundStyle(slide.accentColor)
                }

                VStack(spacing: Spacing.l) {
                    Text(slide.title)
                        .font(.displayXL)
                        .foregroundStyle(Color.textPrimary)
                        .multilineTextAlignment(.center)
                    Text(slide.subtitle)
                        .font(.bodyL)
                        .foregroundStyle(Color.textSecondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(6)
                        .padding(.horizontal, Spacing.xl)
                }

                Spacer().frame(height: 160)
            }
        }
        }
    }
}
