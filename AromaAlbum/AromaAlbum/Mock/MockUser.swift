import Foundation

extension User {
    static let mock = User(
        id: UUID(),
        nickname: "Yaqi",
        avatarName: "person.crop.circle.fill",
        totalCards: 47,
        totalKm: 3842,
        joinDate: Calendar.current.date(byAdding: .month, value: -6, to: .now)!,
        subscription: Subscription(
            tier: .annual,
            expiresAt: Calendar.current.date(byAdding: .year, value: 1, to: .now)!
        )
    )
}
