import SwiftUI

struct SkinPickerView: View {
    @Binding var selected: DeviceSkin

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.l) {
                Spacer(minLength: Spacing.l)
                ForEach(DeviceSkin.allCases, id: \.self) { skin in
                    Button(action: { Haptic.selection(); selected = skin }) {
                        VStack(spacing: Spacing.s) {
                            ZStack {
                                Circle()
                                    .fill(selected == skin ? Color.brandGold.opacity(0.2) : Color.bgGlass)
                                    .frame(width: 80, height: 80)
                                    .overlay(Circle().strokeBorder(selected == skin ? Color.brandGold : Color.white.opacity(0.1),
                                                                   lineWidth: selected == skin ? 2 : 1))

                                CatDeviceView(skin: skin, size: 60, isOnline: false)
                            }
                            Text(skin.displayName)
                                .font(.captionM)
                                .foregroundStyle(selected == skin ? Color.brandGold : Color.textSecondary)
                        }
                    }
                    .buttonStyle(.plain)
                    .animation(.easeInOut(duration: 0.15), value: selected)
                }
                Spacer(minLength: Spacing.l)
            }
            .padding(.vertical, Spacing.s)
        }
    }
}
