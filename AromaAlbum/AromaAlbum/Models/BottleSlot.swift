import Foundation

struct BottleSlot: Identifiable, Equatable {
    let id: String          // "A"~"D"
    var scentName: String
    var family: ScentFamily
    var level: Double       // 0..1 remaining
    var lastUsed: Date?
    var totalUses: Int
    var notes: [String]     // top/middle/base
}
