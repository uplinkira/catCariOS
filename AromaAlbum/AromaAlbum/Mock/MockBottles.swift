import Foundation

extension BottleSlot {
    static let mockAll: [BottleSlot] = [
        BottleSlot(id: "A", scentName: "海岸微风", family: .ocean,  level: 0.72, lastUsed: .now, totalUses: 38, notes: ["海盐", "雪松", "琥珀"]),
        BottleSlot(id: "B", scentName: "柠檬森林", family: .citrus, level: 0.55, lastUsed: .now, totalUses: 24, notes: ["柠檬", "佛手柑", "白麝香"]),
        BottleSlot(id: "C", scentName: "玫瑰晨露", family: .floral, level: 0.18, lastUsed: .now, totalUses: 61, notes: ["玫瑰", "牡丹", "广藿香"]),
        BottleSlot(id: "D", scentName: "檀木沉香", family: .woody,  level: 0.89, lastUsed: .now, totalUses: 12, notes: ["檀香", "雪松", "岩兰草"]),
    ]
}
