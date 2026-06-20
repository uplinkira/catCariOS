import SwiftUI
import Combine

@MainActor
final class AppState: ObservableObject {
    @Published var memories: [Memory] = Memory.mockAll
    @Published var bottles: [BottleSlot] = BottleSlot.mockAll
    @Published var device: Device = Device.mock
    @Published var currentUser: User = User.mock
    @Published var selectedTab: Int = 0
    @Published var showCapture = false
    @Published var showAICompanion = false
    @Published var showOnboarding: Bool = false
    @Published var hasCompletedOnboarding: Bool = true

    var totalCards: Int { memories.count }
    var totalKm: Double { device.totalKmDriven }

    func addMemory(_ memory: Memory) {
        withAnimation { memories.insert(memory, at: 0) }
    }

    func replayMemory(_ memory: Memory) {
        Haptic.success()
        // In production: send replay command to device BLE/API
    }

    func quickSpray(recipe: ScentRecipe) {
        Haptic.medium()
        device.currentRecipeId = recipe.id
    }
}
