import Foundation
import CoreLocation

extension ScentRecipe {
    static func make(_ name: String, family: ScentFamily) -> ScentRecipe {
        ScentRecipe(id: UUID(), name: name, family: family,
                    topNotes: ["海盐", "柠檬"], middleNotes: ["雪松"], baseNotes: ["琥珀"],
                    intensity: 0.7, durationMinutes: 8,
                    bottleRatios: ["A": 0.6, "B": 0.4])
    }
}

extension Memory {
    static let mockAll: [Memory] = [
        Memory(id: UUID(), title: "海岸黄昏", subtitle: "2026 · 春 · 滨海公路",
               date: .now, recipe: .make("海岸黄昏", family: .ocean),
               emotion: .peaceful, sceneType: .coastal,
               locationName: "广东 · 汕尾海边公路",
               coordinate: CLLocationCoordinate2D(latitude: 22.77, longitude: 115.37),
               imageName: "Hero/Sunset", isLivePhoto: true, kmDriven: 128, replayCount: 3),

        Memory(id: UUID(), title: "山间松风", subtitle: "2026 · 春 · 山间公路",
               date: Calendar.current.date(byAdding: .day, value: -3, to: .now)!,
               recipe: .make("深山松针", family: .woody),
               emotion: .adventurous, sceneType: .mountain,
               locationName: "广东 · 韶关丹霞山",
               coordinate: CLLocationCoordinate2D(latitude: 25.02, longitude: 113.74),
               imageName: "Hero/Sky", isLivePhoto: false, kmDriven: 243, replayCount: 1),

        Memory(id: UUID(), title: "城市早晨", subtitle: "2026 · 春 · 城市道路",
               date: Calendar.current.date(byAdding: .day, value: -7, to: .now)!,
               recipe: .make("晨间咖啡", family: .gourmand),
               emotion: .energetic, sceneType: .cityRoad,
               locationName: "广州 · 珠江新城",
               coordinate: CLLocationCoordinate2D(latitude: 23.12, longitude: 113.32),
               imageName: "Hero/Sky", isLivePhoto: false, kmDriven: 22, replayCount: 5),

        Memory(id: UUID(), title: "高速云海", subtitle: "2026 · 冬 · 高速行驶",
               date: Calendar.current.date(byAdding: .day, value: -14, to: .now)!,
               recipe: .make("东方香料", family: .oriental),
               emotion: .nostalgic, sceneType: .highway,
               locationName: "广东 · 乐广高速",
               coordinate: CLLocationCoordinate2D(latitude: 23.4, longitude: 113.6),
               imageName: "Hero/Sunset", isLivePhoto: true, kmDriven: 387, replayCount: 0),

        Memory(id: UUID(), title: "柠檬暴雨", subtitle: "2025 · 秋 · 城市道路",
               date: Calendar.current.date(byAdding: .day, value: -21, to: .now)!,
               recipe: .make("地中海夏夜", family: .citrus),
               emotion: .melancholy, sceneType: .cityRoad,
               locationName: "深圳 · 南山区",
               coordinate: CLLocationCoordinate2D(latitude: 22.53, longitude: 113.92),
               imageName: "Hero/Sky", isLivePhoto: false, kmDriven: 15, replayCount: 2),

        Memory(id: UUID(), title: "露营篝火", subtitle: "2025 · 秋 · 露营",
               date: Calendar.current.date(byAdding: .day, value: -30, to: .now)!,
               recipe: .make("薄荷草原", family: .aromatic),
               emotion: .joyful, sceneType: .camping,
               locationName: "广东 · 英德",
               coordinate: CLLocationCoordinate2D(latitude: 24.17, longitude: 113.39),
               imageName: "Hero/Sunset", isLivePhoto: true, kmDriven: 198, replayCount: 4),
    ]
}
