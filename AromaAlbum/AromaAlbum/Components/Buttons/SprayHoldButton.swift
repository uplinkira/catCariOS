import SwiftUI

struct SprayHoldButton: View {
    @Binding var isHolding: Bool
    var onComplete: () -> Void

    @State private var progress: Double = 0
    @State private var timer: Timer?
    private let holdDuration = 1.5

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.brandGold.opacity(0.2), lineWidth: 4)
                .frame(width: 80, height: 80)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(Color.gradientGold, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .frame(width: 80, height: 80)
                .rotationEffect(.degrees(-90))
                .animation(.linear(duration: 0.05), value: progress)

            Circle()
                .fill(isHolding ? Color.brandGold.opacity(0.25) : Color.bgGlass)
                .frame(width: 68, height: 68)
                .animation(.easeInOut(duration: 0.15), value: isHolding)

            Image(systemName: "wind")
                .font(.system(size: 28))
                .foregroundStyle(isHolding ? Color.brandGold : Color.textSecondary)
                .scaleEffect(isHolding ? 1.15 : 1)
                .animation(.spring(response: 0.3), value: isHolding)
        }
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    if !isHolding { startHolding() }
                }
                .onEnded { _ in stopHolding() }
        )
    }

    private func startHolding() {
        isHolding = true
        Haptic.medium()
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { _ in
            DispatchQueue.main.async {
                progress += 0.05 / holdDuration
                if progress >= 1 {
                    stopHolding()
                    onComplete()
                }
            }
        }
    }

    private func stopHolding() {
        isHolding = false
        timer?.invalidate()
        timer = nil
        withAnimation(.easeOut(duration: 0.3)) { progress = 0 }
    }
}
