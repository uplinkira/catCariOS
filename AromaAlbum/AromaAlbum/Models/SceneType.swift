import Foundation

enum SceneType: String, CaseIterable, Codable {
    case highway    = "高速行驶"
    case cityRoad   = "城市道路"
    case mountain   = "山间公路"
    case coastal    = "滨海公路"
    case camping    = "露营"
    case parking    = "停车等待"
    case tunnel     = "隧道"
    case unknown    = "未知场景"

    var icon: String {
        switch self {
        case .highway:  return "road.lanes"
        case .cityRoad: return "building.2"
        case .mountain: return "mountain.2"
        case .coastal:  return "water.waves"
        case .camping:  return "tent"
        case .parking:  return "parkingsign"
        case .tunnel:   return "road.lanes.dashed.left.and.right"
        case .unknown:  return "location"
        }
    }
}
