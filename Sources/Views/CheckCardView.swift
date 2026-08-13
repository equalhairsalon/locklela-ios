import SwiftUI

struct CheckCardView: View {
    let item: CheckItem
    let onConfirm: () -> Void

    var body: some View {
        Button(action: onConfirm) {
            HStack(spacing: 16) {
                Text(item.emoji)
                    .font(.system(size: 32))

                VStack(alignment: .leading, spacing: 5) {
                    Text(item.title)
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.primary)

                    if let date = item.lastConfirmedAt {
                        Text("已確認 · \(date.formatted(date: .omitted, time: .shortened))")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    } else {
                        Text("還沒確認")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                Image(systemName: item.lastConfirmedAt == nil
                      ? "circle"
                      : "checkmark.circle.fill")
                    .font(.system(size: 28))
                    .foregroundStyle(item.lastConfirmedAt == nil
                                     ? .secondary
                                     : .green)
            }
            .padding(18)
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(.thinMaterial)
            )
        }
        .buttonStyle(.plain)
    }
}
