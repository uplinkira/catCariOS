import SwiftUI

struct QRShareSheet: View {
    let memory: Memory
    @State private var showSheet = false

    var body: some View {
        Button(action: { showSheet = true; Haptic.light() }) {
            Image(systemName: "qrcode")
                .font(.system(size: 16))
                .foregroundStyle(Color.textSecondary)
                .padding(10)
                .background(Color.black.opacity(0.4))
                .clipShape(Circle())
        }
        .sheet(isPresented: $showSheet) {
            QRShareDetail(memory: memory)
        }
    }
}

private struct QRShareDetail: View {
    let memory: Memory
    @Environment(\.dismiss) var dismiss

    private var qrString: String {
        "haqimi://memory?id=\(memory.id)&title=\(memory.title)&recipe=\(memory.recipe.name)"
    }

    private var qrImage: UIImage? {
        QRCodeGenerator.generate(from: qrString, size: 200)
    }

    var body: some View {
        ZStack {
            Color.bgDeep.ignoresSafeArea()
            VStack(spacing: Spacing.xl) {
                HStack {
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill").font(.system(size: 24)).foregroundStyle(Color.textMuted)
                    }
                }
                .padding()

                VStack(spacing: Spacing.m) {
                    Text("分享气味配方").font(.displayM).foregroundStyle(Color.textPrimary)
                    Text("扫描二维码，朋友可在 HaQimi App 中\n复现「\(memory.title)」的气味")
                        .font(.bodyM)
                        .foregroundStyle(Color.textSecondary)
                        .multilineTextAlignment(.center)
                }

                // QR code
                GlassCard(padding: Spacing.xl) {
                    VStack(spacing: Spacing.l) {
                        if let img = qrImage {
                            Image(uiImage: img)
                                .interpolation(.none)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 200, height: 200)
                                .colorInvert()
                                .colorMultiply(Color.brandGold)
                        }

                        VStack(spacing: 4) {
                            Text(memory.title).font(.labelL).foregroundStyle(Color.textPrimary)
                            Text(memory.recipe.name + " · " + memory.recipe.family.rawValue)
                                .font(.captionM)
                                .foregroundStyle(Color.textSecondary)
                        }

                        HStack(spacing: 4) {
                            Image(systemName: "hare.fill").font(.captionS).foregroundStyle(Color.brandGold)
                            Text("HaQimi · 智驾气味相册").font(.captionS).foregroundStyle(Color.textMuted).tracking(1)
                        }
                    }
                }
                .padding(.horizontal, Spacing.l)

                BrandButton(title: "保存图片 / 分享") {
                    Haptic.success()
                    dismiss()
                }
                .padding(.horizontal, Spacing.l)

                Spacer()
            }
        }
    }
}
