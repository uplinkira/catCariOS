import Foundation

enum EmotionTag: String, CaseIterable, Codable {
    case calm      = "平静"
    case joyful    = "愉悦"
    case romantic  = "浪漫"
    case nostalgic = "怀旧"
    case energetic = "活力"
    case melancholy = "忧郁"
    case peaceful  = "安详"
    case adventurous = "探险"

    var emoji: String {
        switch self {
        case .calm:        return "😌"
        case .joyful:      return "😄"
        case .romantic:    return "💕"
        case .nostalgic:   return "🌅"
        case .energetic:   return "⚡"
        case .melancholy:  return "🌧"
        case .peaceful:    return "🍃"
        case .adventurous: return "🗺"
        }
    }
}
