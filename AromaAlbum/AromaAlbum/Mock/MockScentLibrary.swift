import Foundation

struct LibraryScent: Identifiable {
    let id = UUID()
    var name: String
    var family: ScentFamily
    var description: String
    var season: String
    var isRecommended: Bool
}

extension LibraryScent {
    static let mockAll: [LibraryScent] = [
        LibraryScent(name: "海岸黄昏", family: .ocean,    description: "夕阳下的海风，带着盐粒与木香", season: "夏", isRecommended: true),
        LibraryScent(name: "晨间咖啡", family: .gourmand, description: "烘焙咖啡豆的温暖，唤醒清晨", season: "全年", isRecommended: true),
        LibraryScent(name: "初春樱花", family: .floral,   description: "樱花盛开时的甜柔气息", season: "春", isRecommended: false),
        LibraryScent(name: "深山松针", family: .woody,    description: "高山松林，清冽而深邃", season: "冬", isRecommended: false),
        LibraryScent(name: "地中海夏夜", family: .citrus, description: "柠檬与夜茉莉的地中海记忆", season: "夏", isRecommended: true),
        LibraryScent(name: "雨后草地", family: .aromatic, description: "雨水浸润泥土与青草的清新", season: "秋", isRecommended: false),
        LibraryScent(name: "东方香料", family: .oriental, description: "肉桂、丁香与乳香的神秘融合", season: "冬", isRecommended: false),
        LibraryScent(name: "蜜桃花园", family: .fruity,  description: "熟透蜜桃在正午阳光下的香甜", season: "夏", isRecommended: true),
    ]
}
