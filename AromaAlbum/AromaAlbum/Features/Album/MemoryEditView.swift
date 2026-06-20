import SwiftUI

struct MemoryEditView: View {
    @Binding var memory: Memory
    @Environment(\.dismiss) var dismiss

    @State private var title: String = ""
    @State private var selectedEmotion: EmotionTag = .calm

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bgDeep.ignoresSafeArea()
                Form {
                    Section("标题") {
                        TextField("记忆名称", text: $title)
                            .foregroundStyle(Color.textPrimary)
                    }
                    .listRowBackground(Color.bgCard)

                    Section("情绪") {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(EmotionTag.allCases, id: \.self) { tag in
                                    VStack(spacing: 4) {
                                        Text(tag.emoji).font(.title2)
                                        Text(tag.rawValue).font(.captionS)
                                            .foregroundStyle(selectedEmotion == tag ? Color.brandGold : Color.textMuted)
                                    }
                                    .padding(Spacing.s)
                                    .background(selectedEmotion == tag ? Color.brandGold.opacity(0.15) : Color.clear)
                                    .clipShape(RoundedRectangle(cornerRadius: Radius.s))
                                    .onTapGesture { selectedEmotion = tag }
                                }
                            }
                        }
                    }
                    .listRowBackground(Color.bgCard)
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("编辑记忆")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        memory.title = title.isEmpty ? memory.title : title
                        memory.emotion = selectedEmotion
                        dismiss()
                    }
                    .foregroundStyle(Color.brandGold)
                }
            }
            .onAppear {
                title = memory.title
                selectedEmotion = memory.emotion
            }
        }
    }
}
