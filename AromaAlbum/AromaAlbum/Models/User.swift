import Foundation

struct User: Identifiable {
    let id: UUID
    var nickname: String
    var avatarName: String
    var totalCards: Int
    var totalKm: Double
    var joinDate: Date
    var subscription: Subscription?
}
