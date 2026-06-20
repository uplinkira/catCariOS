import SwiftUI

struct DeviceStatusCard: View {
    @EnvironmentObject var appState: AppState

    private var device: Device { appState.device }

    var body: some View {
        GlassCard {
            HStack(spacing: Spacing.l) {
                CatDeviceView(skin: device.skin, size: 80, isOnline: device.isOnline)

                VStack(alignment: .leading, spacing: Spacing.s) {
                    HStack {
                        Text(device.name)
                            .font(.labelL)
                            .foregroundStyle(Color.textPrimary)
                        Spacer()
                        HStack(spacing: 4) {
                            Circle()
                                .fill(device.isOnline ? Color.statusOnline : Color.statusError)
                                .frame(width: 7, height: 7)
                            Text(device.isOnline ? "在线" : "离线")
                                .font(.captionM)
                                .foregroundStyle(device.isOnline ? Color.statusOnline : Color.statusError)
                        }
                    }

                    HStack(spacing: Spacing.m) {
                        statItem(icon: "battery.75", value: "\(Int(device.batteryLevel * 100))%")
                        statItem(icon: "wifi", value: "\(device.wifiStrength)/4")
                        statItem(icon: "road.lanes", value: "\(Int(device.totalKmDriven)) km")
                    }

                    // Bottle levels
                    HStack(spacing: Spacing.s) {
                        ForEach(appState.bottles) { bottle in
                            BottleLevel(bottle: bottle, showLabel: true)
                        }
                    }
                }
            }
        }
        .padding(.horizontal, Spacing.l)
    }

    private func statItem(icon: String, value: String) -> some View {
        HStack(spacing: 3) {
            Image(systemName: icon).font(.captionS).foregroundStyle(Color.textMuted)
            Text(value).font(.captionM).foregroundStyle(Color.textSecondary)
        }
    }
}
