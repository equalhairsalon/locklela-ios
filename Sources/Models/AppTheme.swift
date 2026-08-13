import SwiftUI
import UIKit

enum AppTheme {
    static let background = Color(red: 0.985, green: 0.955, blue: 0.895)
    static let backgroundDeep = Color(red: 0.955, green: 0.885, blue: 0.76)
    static let card = Color(red: 1.00, green: 0.985, blue: 0.945)
    static let cardWarm = Color(red: 0.99, green: 0.955, blue: 0.88)
    static let ink = Color(red: 0.18, green: 0.12, blue: 0.08)
    static let brown = Color(red: 0.34, green: 0.20, blue: 0.12)
    static let accent = Color(red: 0.91, green: 0.55, blue: 0.10)
    static let accentSoft = Color(red: 0.97, green: 0.75, blue: 0.39)
    static let success = Color(red: 0.30, green: 0.57, blue: 0.20)
    static let muted = Color(red: 0.48, green: 0.40, blue: 0.33)
    static let outline = Color(red: 0.45, green: 0.30, blue: 0.18).opacity(0.14)
    static let shadow = Color.black.opacity(0.055)
}

enum LockFont {
    static func font(
        size: CGFloat,
        weight: Font.Weight = .regular,
        role: Font.TextStyle = .body,
        style: TypographyStyle,
        language: AppLanguage
    ) -> Font {
        switch style {
        case .warmHand:
            if let name = availableHandFont(language: language) {
                return .custom(name, size: size, relativeTo: role)
            }
            return .system(size: size, weight: weight, design: .rounded)

        case .softRounded:
            return .system(size: size, weight: weight, design: .rounded)

        case .cleanModern:
            return .system(size: size, weight: weight, design: .default)
        }
    }

    private static func availableHandFont(language: AppLanguage) -> String? {
        let candidates: [String]
        switch language {
        case .traditionalChinese:
            candidates = ["HanziPenTC-W5", "HanziPenTC-W3"]
        case .english:
            candidates = ["ChalkboardSE-Regular", "MarkerFelt-Wide"]
        case .japanese:
            candidates = ["HiraMaruProN-W4"]
        case .korean:
            candidates = ["AppleSDGothicNeo-SemiBold", "AppleSDGothicNeo-Regular"]
        }

        return candidates.first(where: { UIFont(name: $0, size: 16) != nil })
    }
}
