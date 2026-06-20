import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @State private var wakeWord = "HaQimi"
    @State private var autoCapture = true
    @State private var hapticEnabled = true
    @State private var notifyLowInk = true
    @State private var darkMode = true

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bgDeep.ignoresSafeArea()
                Form {
                    Section("唤醒设置") {
                        HStack {
                            Text("唤醒词").foregroundStyle(Color.textPrimary)
                            Spacer()
                            Text(wakeWord).foregroundStyle(Color.textMuted)
                        }
                        Toggle("自动场景捕捉", isOn: $autoCapture)
                            .tint(Color.brandGold)
                    }
                    .listRowBackground(Color.bgCard)

                    Section("体验") {
                        Toggle("触觉反馈", isOn: $hapticEnabled)
                            .tint(Color.brandGold)
                        Toggle("低墨提醒", isOn: $notifyLowInk)
                            .tint(Color.brandGold)
                    }
                    .listRowBackground(Color.bgCard)

                    Section("账号") {
                        Button("清除缓存") { Haptic.light() }
                            .foregroundStyle(Color.textSecondary)
                        Button("退出登录") { Haptic.warning() }
                            .foregroundStyle(Color.statusError)
                    }
                    .listRowBackground(Color.bgCard)
                }
                .scrollContentBackground(.hidden)
                .foregroundStyle(Color.textPrimary)
            }
            .navigationTitle("设置")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("完成") { dismiss() }.foregroundStyle(Color.brandGold)
                }
            }
        }
    }
}
