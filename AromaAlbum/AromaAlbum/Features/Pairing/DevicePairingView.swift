import SwiftUI

struct DevicePairingView: View {
    @Environment(\.dismiss) var dismiss
    @State private var scanning = false
    @State private var found = false
    @State private var progress: Double = 0

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bgDeep.ignoresSafeArea()
                VStack(spacing: Spacing.xxl) {
                    Spacer()

                    ZStack {
                        ForEach(0..<3) { i in
                            Circle()
                                .stroke(Color.brandGold.opacity(0.15 - Double(i) * 0.04), lineWidth: 1)
                                .frame(width: CGFloat(120 + i * 60), height: CGFloat(120 + i * 60))
                                .scaleEffect(scanning ? 1.1 : 1)
                                .animation(.easeInOut(duration: 1.2 + Double(i) * 0.3).repeatForever(), value: scanning)
                        }

                        if found {
                            CatDeviceView(skin: .sky, size: 100, isOnline: true)
                        } else {
                            Image(systemName: scanning ? "antenna.radiowaves.left.and.right" : "bluetooth")
                                .font(.system(size: 48, weight: .ultraLight))
                                .foregroundStyle(scanning ? Color.brandGold : Color.textMuted)
                                .symbolEffect(.pulse, isActive: scanning)
                        }
                    }

                    VStack(spacing: Spacing.m) {
                        Text(found ? "发现 HaQimi！" : scanning ? "正在搜索设备..." : "配对你的 HaQimi")
                            .font(.displayM)
                            .foregroundStyle(Color.textPrimary)
                            .contentTransition(.opacity)
                        Text(found ? "点击确认完成配对" : scanning ? "请确保设备已开机且在附近" : "通过蓝牙连接你的智驾气味相册设备")
                            .font(.bodyM)
                            .foregroundStyle(Color.textSecondary)
                            .multilineTextAlignment(.center)
                    }

                    if !scanning && !found {
                        BrandButton(title: "开始搜索", isFullWidth: false) { startScan() }
                    } else if found {
                        BrandButton(title: "确认配对") { dismiss() }
                            .padding(.horizontal, Spacing.l)
                    }

                    Spacer()
                }
                .padding()
                .animation(.spring(response: 0.5), value: found)
                .animation(.spring(response: 0.4), value: scanning)
            }
            .navigationTitle("配对设备")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }.foregroundStyle(Color.textSecondary)
                }
            }
        }
    }

    private func startScan() {
        scanning = true
        Haptic.medium()
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            Haptic.success()
            found = true
            scanning = false
        }
    }
}

#Preview { DevicePairingView() }
