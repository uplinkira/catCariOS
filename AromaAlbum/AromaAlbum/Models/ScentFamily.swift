import Foundation

enum ScentFamily: String, CaseIterable, Codable {
    case ocean    = "海洋"
    case citrus   = "柑橘"
    case floral   = "花香"
    case woody    = "木质"
    case oriental = "东方"
    case aromatic = "草本"
    case fruity   = "果香"
    case gourmand = "美食"

    var emoji: String {
        switch self {
        case .ocean:    return "🌊"
        case .citrus:   return "🍋"
        case .floral:   return "🌸"
        case .woody:    return "🌲"
        case .oriental: return "🕌"
        case .aromatic: return "🌿"
        case .fruity:   return "🍑"
        case .gourmand: return "🍰"
        }
    }

    var description: String {
        switch self {
        case .ocean:    return "清凉海风，唤醒自由感"
        case .citrus:   return "明亮活力，阳光气息"
        case .floral:   return "浪漫花园，柔情绽放"
        case .woody:    return "深沉大地，稳重从容"
        case .oriental: return "神秘东方，异域深邃"
        case .aromatic: return "草本清新，自然呼吸"
        case .fruity:   return "甜美果园，青春活力"
        case .gourmand: return "温暖美食，幸福记忆"
        }
    }
}
