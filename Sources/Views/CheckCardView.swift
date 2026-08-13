import SwiftUI

struct CheckCardView: View {
    let item: CheckItem
    let typography: TypographyStyle
    let language: AppLanguage
    let onConfirm: () -> Void
    let onEdit: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 17)
                    .fill(AppTheme.cardWarm)
                    .frame(width: 62, height: 62)

                if let asset = item.assetName {
                    Image(asset)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 55, height: 55)
                } else {
                    Text(item.emoji)
                        .font(.system(size: 31))
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(item.title)
                    .font(LockFont.font(
                        size: 21,
                        weight: .black,
                        role: .title3,
                        style: typography,
                        language: language
                    ))
                    .foregroundStyle(AppTheme.ink)

                Text(
                    item.lastConfirmedAt == nil
                    ? pendingText
                    : item.lastConfirmedAt!.formatted(date: .omitted, time: .shortened)
                )
                .font(.system(size: 12, weight: .medium, design: .rounded))
                .foregroundStyle(AppTheme.muted)
            }

            Spacer()

            Button(action: onConfirm) {
                ZStack {
                    Circle()
                        .fill(
                            item.lastConfirmedAt == nil
                            ? Color(red: 0.92, green: 0.88, blue: 0.80)
                            : AppTheme.success
                        )
                        .frame(width: 52, height: 52)

                    Image(systemName: item.lastConfirmedAt == nil ? "circle" : "checkmark")
                        .font(.system(size: 22, weight: .black))
                        .foregroundStyle(
                            item.lastConfirmedAt == nil
                            ? AppTheme.muted
                            : .white
                        )
                }
            }
            .buttonStyle(.plain)

            Button(action: onEdit) {
                Image(systemName: "ellipsis")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(AppTheme.muted)
                    .frame(width: 26, height: 40)
            }
            .buttonStyle(.plain)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 21, style: .continuous)
                .fill(AppTheme.card.opacity(0.95))
                .overlay(
                    RoundedRectangle(cornerRadius: 21)
                        .stroke(AppTheme.outline, lineWidth: 1)
                )
                .shadow(color: AppTheme.shadow, radius: 5, y: 2)
        )
    }

    private var pendingText: String {
        switch language {
        case .traditionalChinese:
            return "\(item.completedVerb)嗎？"
        case .english:
            return "Not confirmed yet"
        case .japanese:
            return "まだ未確認"
        case .korean:
            return "아직 확인 전"
        }
    }
}
