import Foundation

enum DeviceSkin: String, CaseIterable, Codable {
    case black    = "Black"
    case orange   = "Orange"
    case cream    = "Cream"
    case lavender = "Lavender"
    case sky      = "Sky"

    var displayName: String {
        switch self {
        case .black:    return "暗夜黑"
        case .orange:   return "橘焰橙"
        case .cream:    return "奶油白"
        case .lavender: return "薰衣紫"
        case .sky:      return "天空蓝"
        }
    }

    var assetName: String { "Cat/\(rawValue)" }
}
