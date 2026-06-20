import SwiftUI

struct WakeOrb: View {
    var isListening = false
    var onLongPress: () -> Void

    @State private var scale: CGFloat = 1
    @State private var ring1: CGFloat = 1
    @State private var ring2: CGFloat = 1

    var body: some View {
        ZStack {
            // Outer rings when listening
            if isListening {
                Circle()
                    .stroke(Color.brandGold.opacity(0.15), lineWidth: 1)
                    .scaleEffect(ring1)
                    .opacity(ring1 > 1.8 ? 0 : 1)
                Circle()
                    .stroke(Color.brandGold.opacity(0.1), lineWidth: 1)
                    .scaleEffect(ring2)
                    .opacity(ring2 > 2.2 ? 0 : 1)
            }

            // Core
            Circle()
                .fill(
                    RadialGradient(
                        colors: isListening
                            ? [Color.brandGold.opacity(0.9), Color.brandAmber.opacity(0.5)]
                            : [Color.bgGlass, Color.bgCard],
                        center: .center,
                        startRadius: 0,
                        endRadius: 56
                    )
                )
                .frame(width: 112, height: 112)
                .overlay(
                    Circle().strokeBorder(
                        isListening ? Color.brandGold.opacity(0.6) : Color.white.opacity(0.12),
                        lineWidth: isListening ? 2 : 1
                    )
                )
                .scaleEffect(scale)
                .shadow(color: isListening ? Color.brandGold.opacity(0.5) : .clear, radius: 24)

            // Icon
            Image(systemName: isListening ? "waveform" : "camera.aperture")
                .font(.system(size: 36, weight: .ultraLight))
                .foregroundStyle(isListening ? Color.black : Color.brandGold)
                .symbolEffect(.variableColor.iterative, isActive: isListening)
        }
        .frame(width: 200, height: 200)
        .contentShape(Circle())
        .onLongPressGesture(minimumDuration: 0) {
            Haptic.heavy()
            onLongPress()
        }
        .onChange(of: isListening) { _, listening in
            if listening {
                withAnimation(.easeInOut(duration: 0.3)) { scale = 1.08 }
                withAnimation(.easeOut(duration: 1.6).repeatForever(autoreverses: false)) { ring1 = 2.2 }
                withAnimation(.easeOut(duration: 1.6).delay(0.5).repeatForever(autoreverses: false)) { ring2 = 2.5 }
            } else {
                withAnimation(.spring(response: 0.3)) { scale = 1 }
                ring1 = 1; ring2 = 1
            }
        }
    }
}
