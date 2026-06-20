import SwiftUI

struct CaptureStepLiveShot: View {
    var onAdvance: () -> Void
    @State private var countdown = 3
    @State private var started = false
    @State private var captured = false
    @State private var frameFlash = false

    var body: some View {
        VStack(spacing: Spacing.xl) {
            Spacer()

            Text("捕捉 Live 画面")
                .font(.displayM)
                .foregroundStyle(Color.textPrimary)

            // Viewfinder mock
            ZStack {
                RoundedRectangle(cornerRadius: Radius.l)
                    .fill(Color.bgGlass)
                    .frame(width: 280, height: 200)
                    .overlay(
                        RoundedRectangle(cornerRadius: Radius.l)
                            .strokeBorder(captured ? Color.brandGold : Color.white.opacity(0.2), lineWidth: captured ? 2 : 1)
                    )

                if captured {
                    VStack {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 48))
                            .foregroundStyle(Color.brandGold)
                        Text("画面已保存").font(.labelM).foregroundStyle(Color.textPrimary)
                    }
                } else {
                    VStack {
                        Image(systemName: "camera.viewfinder")
                            .font(.system(size: 48))
                            .foregroundStyle(Color.textMuted)
                        if started {
                            Text("\(countdown)")
                                .font(.displayXL)
                                .foregroundStyle(Color.brandGold)
                                .contentTransition(.numericText())
                        }
                    }
                }

                // Corner guides
                ForEach([(0,0),(0,1),(1,0),(1,1)].indices, id: \.self) { _ in }
            }
            .flash(frameFlash)

            if !started {
                BrandButton(title: "开始捕捉", isFullWidth: false) {
                    startCapture()
                }
            } else if captured {
                BrandButton(title: "继续 →", isFullWidth: false) {
                    onAdvance()
                }
            }

            Spacer()
        }
        .padding()
    }

    private func startCapture() {
        started = true
        Haptic.medium()
        var c = 3
        countdown = c
        Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
            c -= 1
            withAnimation { countdown = c }
            if c <= 0 {
                timer.invalidate()
                Haptic.success()
                withAnimation { captured = true }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { onAdvance() }
            }
        }
    }
}

private extension View {
    func flash(_ active: Bool) -> some View {
        overlay(active ? Color.white.opacity(0.3) : Color.clear)
    }
}
