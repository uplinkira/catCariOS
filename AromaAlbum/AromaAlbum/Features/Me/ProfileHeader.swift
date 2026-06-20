import SwiftUI

struct ProfileHeader: View {
    let user: User

    var body: some View {
        HStack(spacing: Spacing.m) {
            ZStack {
                Circle().fill(Color.gradientGold).frame(width: 60, height: 60).goldGlow()
                Text(String(user.nickname.prefix(1)))
                    .font(.displayM.bold())
                    .foregroundStyle(.black)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(user.nickname)
                    .font(.displayM)
                    .foregroundStyle(Color.textPrimary)
                if let sub = user.subscription {
                    HStack(spacing: 4) {
                        Image(systemName: "crown.fill").font(.captionS).foregroundStyle(Color.brandGold)
                        Text(sub.tier.rawValue).font(.captionM).foregroundStyle(Color.brandGold)
                    }
                }
                Text("加入于 \(user.joinDate, style: .date)")
                    .font(.captionS)
                    .foregroundStyle(Color.textMuted)
            }
            Spacer()
        }
        .padding(.horizontal, Spacing.l)
    }
}
