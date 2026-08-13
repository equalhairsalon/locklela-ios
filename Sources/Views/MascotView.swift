import SwiftUI

struct MascotView: View {
    var petName: String = "毛孩"
    var typography: TypographyStyle = .warmHand
    var language: AppLanguage = .traditionalChinese

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            VStack(alignment: .leading, spacing: 2) {
                Text(primaryLine)
                Text(secondaryLine)
            }
            .font(
                LockFont.font(
                    size: 27,
                    weight: .black,
                    role: .title2,
                    style: typography,
                    language: language
                )
            )
            .foregroundStyle(AppTheme.ink)
            .padding(.horizontal, 22)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(Color.white.opacity(0.60))
                    .overlay(
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(AppTheme.outline, lineWidth: 1.5)
                    )
            )
            .padding(.bottom, 86)

            Image("mascot_home")
                .resizable()
                .scaledToFit()
                .frame(height: 190)
                .offset(x: 8, y: 3)
                .shadow(color: AppTheme.shadow, radius: 8, y: 4)
        }
        .frame(height: 248)
    }

    private var primaryLine: String {
        switch language {
        case .traditionalChinese: return "門鎖了嗎？"
        case .english: return "Did you lock the door?"
        case .japanese: return "ドア、ロックした？"
        case .korean: return "문 잠갔어요?"
        }
    }

    private var secondaryLine: String {
        switch language {
        case .traditionalChinese: return "\(petName)餵了嗎？"
        case .english: return "Did you feed \(petName)?"
        case .japanese: return "\(petName)、ごはん食べた？"
        case .korean: return "\(petName) 밥 줬어요?"
        }
    }
}
