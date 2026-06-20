import SwiftUI

struct CatDeviceView: View {
    let skin: DeviceSkin
    var size: CGFloat = 140
    var isOnline = true
    @State private var pulse = false

    var body: some View {
        ZStack {
            if UIImage(named: skin.assetName) != nil {
                Image(skin.assetName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: size, height: size)
            } else {
                // Fallback geometric cat device
                ZStack {
                    RoundedRectangle(cornerRadius: size * 0.18)
                        .fill(
                            LinearGradient(
                                colors: [Color.bgGlass, Color.bgCard],
                                startPoint: .top, endPoint: .bottom
                            )
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: size * 0.18)
                                .strokeBorder(Color.brandGold.opacity(0.3), lineWidth: 1)
                        )
                        .frame(width: size, height: size * 0.85)

                    // Ears
                    HStack(spacing: size * 0.28) {
                        Triangle()
                            .fill(Color.bgGlass)
                            .overlay(Triangle().stroke(Color.brandGold.opacity(0.3), lineWidth: 1))
                            .frame(width: size * 0.18, height: size * 0.18)
                        Triangle()
                            .fill(Color.bgGlass)
                            .overlay(Triangle().stroke(Color.brandGold.opacity(0.3), lineWidth: 1))
                            .frame(width: size * 0.18, height: size * 0.18)
                    }
                    .offset(y: -(size * 0.42) + size * 0.09)

                    // HaQimi logo text
                    Text("HaQimi")
                        .font(.system(size: size * 0.1, weight: .medium, design: .rounded))
                        .foregroundStyle(Color.brandGold.opacity(0.7))
                        .offset(y: size * 0.15)
                }
            }

            // Online status dot
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Circle()
                        .fill(isOnline ? Color.statusOnline : Color.statusError)
                        .frame(width: 10, height: 10)
                        .overlay(
                            Circle()
                                .fill(isOnline ? Color.statusOnline.opacity(0.4) : .clear)
                                .scaleEffect(pulse ? 2.2 : 1)
                                .opacity(pulse ? 0 : 0.8)
                        )
                        .padding(Spacing.xs)
                }
            }
            .frame(width: size, height: size)
        }
        .onAppear {
            guard isOnline else { return }
            withAnimation(.easeInOut(duration: 1.4).repeatForever(autoreverses: false)) {
                pulse = true
            }
        }
    }
}

private struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
            p.closeSubpath()
        }
    }
}

#Preview {
    CatDeviceView(skin: .sky)
        .padding(40)
        .background(Color.bgDeep)
}
