import SwiftUI

struct CheckCardView: View {
    let item: CheckItem
    let onConfirm: () -> Void

    private var actionLabel: String {
        switch item.title {
        case "門": return "鎖了"
        case "瓦斯": return "關了"
        case "鑰匙": return "帶了"
        default: return "好了"
        }
    }

    var body: some View {
        Button(action: onConfirm) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(AppTheme.background)
                        .frame(width: 58, height: 58)

                    Text(item.emoji)
                        .font(.system(size: 31))
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title)
                        .font(.system(size: 21, weight: .bold, design: .rounded))
                        .foregroundStyle(AppTheme.ink)

                    if let date = item.lastConfirmedAt {
                        Text("最後確認 \(date.formatted(date: .omitted, time: .shortened))")
                            .font(.system(size: 13, weight: .medium, design: .rounded))
                            .foregroundStyle(AppTheme.muted)
                    } else {
                        Text("今天還沒確認")
                            .font(.system(size: 13, weight: .medium, design: .rounded))
                            .foregroundStyle(AppTheme.muted)
                    }
                }

                Spacer()

                HStack(spacing: 6) {
                    Image(systemName: item.lastConfirmedAt == nil ? "circle" : "checkmark.circle.fill")
                    Text(actionLabel)
                }
                .font(.system(size: 15, weight: .bold, design: .rounded))
                .foregroundStyle(item.lastConfirmedAt == nil ? AppTheme.muted : AppTheme.success)
                .padding(.horizontal, 13)
                .padding(.vertical, 9)
                .background(
                    Capsule()
                        .fill(
                            item.lastConfirmedAt == nil
                            ? AppTheme.background
                            : AppTheme.success.opacity(0.13)
                        )
                )
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(AppTheme.card)
                    .overlay(
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .stroke(AppTheme.outline, lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
        .sensoryFeedback(.success, trigger: item.lastConfirmedAt)
    }
}
