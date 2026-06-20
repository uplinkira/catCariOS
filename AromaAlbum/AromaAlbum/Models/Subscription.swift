import Foundation

enum SubscriptionTier: String, CaseIterable {
    case free    = "免费版"
    case monthly = "月度会员"
    case season  = "季度会员"
    case annual  = "年度会员"

    var price: String {
        switch self {
        case .free:    return "¥0"
        case .monthly: return "¥39/月"
        case .season:  return "¥99/季"
        case .annual:  return "¥298/年"
        }
    }

    var cardLimit: Int {
        switch self {
        case .free:    return 30
        case .monthly: return 300
        case .season:  return 300
        case .annual:  return Int.max
        }
    }

    var features: [String] {
        switch self {
        case .free:
            return ["保存30张气味卡", "基础AI调香"]
        case .monthly:
            return ["保存300张气味卡", "AI智能推荐", "气味地图", "远程复现"]
        case .season:
            return ["保存300张气味卡", "AI智能推荐", "气味地图", "远程复现", "社交分享"]
        case .annual:
            return ["无限气味卡", "全功能开放", "优先客服", "定制香方"]
        }
    }
}

struct Subscription {
    let tier: SubscriptionTier
    let expiresAt: Date
    var isActive: Bool { expiresAt > Date() }
}
