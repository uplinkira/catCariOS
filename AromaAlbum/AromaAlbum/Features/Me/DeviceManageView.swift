import SwiftUI

struct DeviceManageView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bgDeep.ignoresSafeArea()
                ScrollView(showsIndicators: false) {
                    VStack(spacing: Spacing.xl) {
                        // Device display
                        GlassCard {
                            VStack(spacing: Spacing.l) {
                                CatDeviceView(skin: appState.device.skin, size: 140, isOnline: appState.device.isOnline)

                                VStack(spacing: Spacing.s) {
                                    Text(appState.device.name).font(.displayM).foregroundStyle(Color.textPrimary)
                                    Text("S/N: \(appState.device.serialNumber)").font(.monoM).foregroundStyle(Color.textMuted)
                                    Text("固件 v\(appState.device.firmwareVersion)").font(.captionM).foregroundStyle(Color.textSecondary)
                                }

                                HStack(spacing: Spacing.xl) {
                                    deviceStat("battery.75", "\(Int(appState.device.batteryLevel * 100))%", "电量")
                                    deviceStat("wifi", "\(appState.device.wifiStrength)/4", "Wi-Fi")
                                    deviceStat("road.lanes", "\(Int(appState.device.totalKmDriven)) km", "里程")
                                }
                            }
                        }
                        .padding(.horizontal, Spacing.l)

                        // Skin picker
                        VStack(alignment: .leading, spacing: Spacing.m) {
                            Text("设备配色").font(.labelL).foregroundStyle(Color.textPrimary)
                                .padding(.horizontal, Spacing.l)
                            SkinPickerView(selected: $appState.device.skin)
                        }

                        GhostButton(title: "配对新设备", icon: "plus.circle") {}
                            .padding(.horizontal, Spacing.l)
                    }
                    .padding(.vertical, Spacing.xl)
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("我的 HaQimi")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("完成") { dismiss() }.foregroundStyle(Color.brandGold)
                }
            }
        }
    }

    private func deviceStat(_ icon: String, _ value: String, _ label: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon).foregroundStyle(Color.brandGold)
            Text(value).font(.labelM).foregroundStyle(Color.textPrimary)
            Text(label).font(.captionS).foregroundStyle(Color.textMuted)
        }
    }
}
