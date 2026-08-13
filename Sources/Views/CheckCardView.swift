import SwiftUI

struct CheckCardView: View {
    let item: CheckItem
    let onConfirm: () -> Void
    let onEdit: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Group {
                if let asset = item.assetName {
                    Image(asset).resizable().scaledToFit().padding(5)
                } else {
                    Text(item.emoji).font(.system(size: 31))
                }
            }
            .frame(width: 58, height: 58)
            .background(RoundedRectangle(cornerRadius: 15).fill(Color.white.opacity(0.62)))

            VStack(alignment: .leading, spacing: 3) {
                Text(item.title).font(.system(size: 19, weight: .black, design: .rounded)).foregroundStyle(AppTheme.ink)
                Text(item.lastConfirmedAt == nil ? "\(item.completedVerb)嗎？" : "最後確認 \(item.lastConfirmedAt!.formatted(date: .omitted, time: .shortened))")
                    .font(.system(size: 12, weight: .medium, design: .rounded)).foregroundStyle(AppTheme.muted)
            }
            Spacer()
            Button(action: onConfirm) {
                HStack(spacing: 5) {
                    Image(systemName: item.lastConfirmedAt == nil ? "circle" : "checkmark.circle.fill")
                        .font(.system(size: 27, weight: .bold))
                    if item.lastConfirmedAt != nil { Text(item.completedVerb).font(.system(size: 13, weight: .bold, design: .rounded)) }
                }
                .foregroundStyle(item.lastConfirmedAt == nil ? Color(red:0.78,green:0.70,blue:0.58) : AppTheme.success)
            }.buttonStyle(.plain)
            Button(action:onEdit){ Image(systemName:"pencil").font(.system(size:14,weight:.bold)).foregroundStyle(AppTheme.brown).padding(8) }.buttonStyle(.plain)
        }
        .padding(11)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(AppTheme.card).shadow(color:AppTheme.shadow,radius:8,y:4))
        .overlay(RoundedRectangle(cornerRadius:18).stroke(AppTheme.outline,lineWidth:1))
    }
}
