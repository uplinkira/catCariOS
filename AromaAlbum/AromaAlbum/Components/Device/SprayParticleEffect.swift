import SwiftUI

struct SprayParticle: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var opacity: Double
    var scale: CGFloat
    var color: Color
}

struct SprayParticleEffect: View {
    let color: Color
    @State private var particles: [SprayParticle] = []
    @State private var timer: Timer?

    var body: some View {
        ZStack {
            ForEach(particles) { p in
                Circle()
                    .fill(p.color.opacity(p.opacity))
                    .frame(width: 6 * p.scale, height: 6 * p.scale)
                    .offset(x: p.x, y: p.y)
            }
        }
        .onAppear(perform: start)
        .onDisappear(perform: stop)
    }

    private func start() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { _ in
            DispatchQueue.main.async {
                addParticle()
                fadeParticles()
            }
        }
    }

    private func stop() {
        timer?.invalidate()
    }

    private func addParticle() {
        let angle = Double.random(in: -60...60) * .pi / 180
        let speed = CGFloat.random(in: 40...90)
        let p = SprayParticle(
            x: CGFloat.random(in: -20...20),
            y: 0,
            opacity: Double.random(in: 0.6...1.0),
            scale: CGFloat.random(in: 0.5...1.5),
            color: color
        )
        particles.append(p)

        let idx = particles.count - 1
        withAnimation(.easeOut(duration: 0.8)) {
            particles[idx].x += sin(angle) * speed
            particles[idx].y -= cos(angle) * speed
            particles[idx].opacity = 0
        }
    }

    private func fadeParticles() {
        particles = particles.filter { $0.opacity > 0.01 }
    }
}
