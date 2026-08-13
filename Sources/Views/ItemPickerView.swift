import SwiftUI

struct ItemPickerView: View {
    @Environment(\.dismiss) private var dismiss

    @ObservedObject var store: AppStore
    let replacingIndex: Int

    @State private var customTitle = ""
    @State private var customEmoji = "✨"
    @State private var customVerb = "好了"
    @State private var showingCustom = false

    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.background.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("換一個")
                                .font(.system(size: 30, weight: .black, design: .rounded))
                                .foregroundStyle(AppTheme.ink)

                            Text("免費版有 3 格，但內容都可以自己選。")
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .foregroundStyle(AppTheme.muted)
                        }

                        LazyVGrid(columns: columns, spacing: 10) {
                            ForEach(CheckPreset.defaults) { preset in
                                Button {
                                    store.replaceFreeItem(at: replacingIndex, with: preset)
                                    dismiss()
                                } label: {
                                    VStack(spacing: 8) {
                                        Text(preset.emoji)
                                            .font(.system(size: 31))
                                        Text(preset.title)
                                            .font(.system(size: 14, weight: .bold, design: .rounded))
                                            .foregroundStyle(AppTheme.ink)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 92)
                                    .background(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .fill(AppTheme.card)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                                    .stroke(AppTheme.outline, lineWidth: 1)
                                            )
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }

                        Button {
                            showingCustom.toggle()
                        } label: {
                            Label("自己新增", systemImage: "plus.circle.fill")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 15)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(AppTheme.accent)

                        if showingCustom {
                            customEditor
                        }
                    }
                    .padding(18)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
        }
    }

    private var customEditor: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("我的確認格")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.ink)

            HStack {
                TextField("圖示", text: $customEmoji)
                    .frame(width: 70)

                TextField("例如：離子夾", text: $customTitle)
            }
            .textFieldStyle(.roundedBorder)

            TextField("完成後顯示，例如：拔了", text: $customVerb)
                .textFieldStyle(.roundedBorder)

            Button("使用這一格") {
                store.replaceFreeItem(
                    at: replacingIndex,
                    customTitle: customTitle,
                    emoji: customEmoji,
                    completedVerb: customVerb
                )
                dismiss()
            }
            .buttonStyle(.borderedProminent)
            .tint(AppTheme.accent)
            .disabled(customTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(AppTheme.card)
        )
    }
}
