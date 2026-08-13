import Foundation

enum AppLanguage: String, CaseIterable, Codable, Identifiable {
    case traditionalChinese = "zh-Hant"
    case english = "en"
    case japanese = "ja"
    case korean = "ko"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .traditionalChinese: return "繁體中文"
        case .english: return "English"
        case .japanese: return "日本語"
        case .korean: return "한국어"
        }
    }

    var shortLabel: String {
        switch self {
        case .traditionalChinese: return "中"
        case .english: return "EN"
        case .japanese: return "日"
        case .korean: return "한"
        }
    }
}

enum TypographyStyle: String, CaseIterable, Codable, Identifiable {
    case warmHand = "warmHand"
    case softRounded = "softRounded"
    case cleanModern = "cleanModern"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .warmHand: return "手繪感"
        case .softRounded: return "溫柔圓體"
        case .cleanModern: return "清爽簡約"
        }
    }
}

struct AppPreferences: Codable, Equatable {
    var language: AppLanguage = .traditionalChinese
    var typography: TypographyStyle = .warmHand
    var useIllustratedBackground: Bool = true
}
