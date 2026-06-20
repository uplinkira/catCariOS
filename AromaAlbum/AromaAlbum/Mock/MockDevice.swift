import Foundation

extension Device {
    static let mock = Device(
        id: UUID(),
        name: "我的哈气咪",
        skin: .sky,
        isOnline: true,
        batteryLevel: 0.78,
        wifiStrength: 3,
        currentRecipeId: nil,
        totalKmDriven: 3842,
        firmwareVersion: "1.2.3",
        serialNumber: "HQM2024-0A1B"
    )
}
