import Foundation

struct Device: Identifiable {
    let id: UUID
    var name: String
    var skin: DeviceSkin
    var isOnline: Bool
    var batteryLevel: Double    // 0..1
    var wifiStrength: Int       // 0..4
    var currentRecipeId: UUID?
    var totalKmDriven: Double
    var firmwareVersion: String
    var serialNumber: String
}
