import SwiftUI

enum CaptureStep: Int, CaseIterable {
    case wakeup, liveShot, aiChoosing, spraying, result
}

struct CaptureSheet: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var step: CaptureStep = .wakeup
    @State private var isListening = false
    @State private var generatedMemory: Memory? = nil

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()

            VStack(spacing: 0) {
                // Progress bar
                HStack(spacing: Spacing.xs) {
                    ForEach(CaptureStep.allCases, id: \.self) { s in
                        Capsule()
                            .fill(s.rawValue <= step.rawValue ? Color.brandGold : Color.bgGlass)
                            .frame(height: 3)
                    }
                }
                .padding(.horizontal, Spacing.xl)
                .padding(.top, Spacing.xl)

                // Close
                HStack {
                    Spacer()
                    Button(action: { Haptic.light(); dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 16))
                            .foregroundStyle(Color.textSecondary)
                            .padding(10)
                            .background(Color.bgGlass)
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, Spacing.l)
                .padding(.top, Spacing.m)

                // Step content
                ZStack {
                    switch step {
                    case .wakeup:
                        CaptureStepWakeup(isListening: $isListening) { advance() }
                    case .liveShot:
                        CaptureStepLiveShot { advance() }
                    case .aiChoosing:
                        CaptureStepAIChoosing { advance() }
                    case .spraying:
                        CaptureStepSpraying { advance() }
                    case .result:
                        CaptureStepResult(memory: generatedMemory ?? Memory.mockAll[0]) {
                            if let m = generatedMemory { appState.addMemory(m) }
                            dismiss()
                        }
                    }
                }
                .transition(.asymmetric(
                    insertion: .move(edge: .trailing).combined(with: .opacity),
                    removal: .move(edge: .leading).combined(with: .opacity)
                ))
                .animation(.spring(response: 0.5), value: step)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .onAppear {
            generatedMemory = Memory.mockAll.randomElement()
        }
    }

    private func advance() {
        Haptic.medium()
        if let next = CaptureStep(rawValue: step.rawValue + 1) {
            withAnimation { step = next }
        }
    }
}
