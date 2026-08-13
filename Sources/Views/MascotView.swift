import SwiftUI

struct MascotView: View {
    var petName: String = "毛孩"
    var body: some View {
        ZStack(alignment: .bottom) {
            Image("mascot_home")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 250)
                .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))

            VStack(alignment: .leading, spacing: 0) {
                Text("門鎖了嗎？")
                Text("\(petName)餵了嗎？")
            }
            .font(.system(size: 27, weight: .black, design: .rounded))
            .foregroundStyle(AppTheme.ink)
            .padding(.horizontal, 22)
            .padding(.vertical, 13)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(AppTheme.card.opacity(0.97))
                    .overlay(RoundedRectangle(cornerRadius: 28).stroke(AppTheme.brown.opacity(0.34), lineWidth: 1.5))
            )
            .offset(x: -48, y: -128)
        }
        .frame(height: 270)
    }
}
