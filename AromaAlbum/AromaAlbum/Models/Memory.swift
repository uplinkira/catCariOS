import Foundation
import CoreLocation

struct Memory: Identifiable, Equatable {
    let id: UUID
    var title: String
    var subtitle: String
    var date: Date
    var recipe: ScentRecipe
    var emotion: EmotionTag
    var sceneType: SceneType
    var locationName: String
    var coordinate: CLLocationCoordinate2D?
    var imageName: String       // Asset name or photo path
    var isLivePhoto: Bool
    var kmDriven: Double
    var replayCount: Int

    static func == (lhs: Memory, rhs: Memory) -> Bool { lhs.id == rhs.id }
}
