import SwiftUI

struct CheckCardView: View {
    let item: CheckItem
    let onConfirm: () -> Void
    let onEdit: () -> Void

    var body: some View {
        HStack(spacing: 14) {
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
                        Text(item.completedVerb)
                    }
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(item.lastConfirmedAt == nil ? AppTheme.muted : AppTheme.success)
                    .padding(.horizontal, 12)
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
            }
            .buttonStyle(.plain)

            Button(action: onEdit) {
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(AppTheme.muted)
                    .frame(width: 34, height: 44)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("更換\(item.title)")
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
}
