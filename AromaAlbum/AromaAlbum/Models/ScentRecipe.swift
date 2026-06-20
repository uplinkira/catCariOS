import Foundation

struct ScentRecipe: Identifiable, Equatable {
    let id: UUID
    var name: String
    var family: ScentFamily
    var topNotes: [String]
    var middleNotes: [String]
    var baseNotes: [String]
    var intensity: Double           // 0..1
    var durationMinutes: Int
    var bottleRatios: [String: Double]  // bottleId -> ratio 0..1
}
