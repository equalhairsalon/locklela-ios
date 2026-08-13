import Foundation

enum LocklelaTextKey: String {
    case brandSubtitle
    case beforeLeaving
    case checkAgain
    case allConfirmed
    case allDone
    case freeThreeSlots
    case home
    case records
    case settings
    case appearance
    case language
    case typography
    case background
    case illustratedBackground
    case chooseStyle
    case locationReminder
}

enum LocklelaText {
    static func value(_ key: LocklelaTextKey, language: AppLanguage) -> String {
        switch language {
        case .traditionalChinese:
            return zh[key] ?? key.rawValue
        case .english:
            return en[key] ?? key.rawValue
        case .japanese:
            return ja[key] ?? key.rawValue
        case .korean:
            return ko[key] ?? key.rawValue
        }
    }

    private static let zh: [LocklelaTextKey: String] = [
        .brandSubtitle: "出門前，確認一下吧！",
        .beforeLeaving: "出門前",
        .checkAgain: "確認一下吧！",
        .allConfirmed: "一切都確認好了！",
        .allDone: "全部都確認完成！",
        .freeThreeSlots: "免費版 3 格都可以自由更換",
        .home: "首頁",
        .records: "紀錄",
        .settings: "設定",
        .appearance: "主題與外觀",
        .language: "語言",
        .typography: "字體風格",
        .background: "背景",
        .illustratedBackground: "使用插畫背景",
        .chooseStyle: "選擇你喜歡的樣子",
        .locationReminder: "地點與離家提醒"
    ]

    private static let en: [LocklelaTextKey: String] = [
        .brandSubtitle: "One last check before you go.",
        .beforeLeaving: "Before leaving",
        .checkAgain: "check it once.",
        .allConfirmed: "Everything's checked!",
        .allDone: "All done!",
        .freeThreeSlots: "Free plan · 3 customizable checks",
        .home: "Home",
        .records: "History",
        .settings: "Settings",
        .appearance: "Theme & Appearance",
        .language: "Language",
        .typography: "Type Style",
        .background: "Background",
        .illustratedBackground: "Illustrated background",
        .chooseStyle: "Choose your vibe",
        .locationReminder: "Location reminders"
    ]

    private static let ja: [LocklelaTextKey: String] = [
        .brandSubtitle: "出かける前に、もう一度確認。",
        .beforeLeaving: "出かける前に",
        .checkAgain: "確認しよう。",
        .allConfirmed: "全部確認できた！",
        .allDone: "全部完了！",
        .freeThreeSlots: "無料版 · 3項目を自由に変更",
        .home: "ホーム",
        .records: "記録",
        .settings: "設定",
        .appearance: "テーマと外観",
        .language: "言語",
        .typography: "文字スタイル",
        .background: "背景",
        .illustratedBackground: "イラスト背景",
        .chooseStyle: "好きな雰囲気を選ぶ",
        .locationReminder: "位置情報リマインダー"
    ]

    private static let ko: [LocklelaTextKey: String] = [
        .brandSubtitle: "나가기 전, 한 번만 더 확인해요.",
        .beforeLeaving: "나가기 전",
        .checkAgain: "한 번 더 확인!",
        .allConfirmed: "전부 확인했어요!",
        .allDone: "모두 완료!",
        .freeThreeSlots: "무료 · 3개 항목 자유 설정",
        .home: "홈",
        .records: "기록",
        .settings: "설정",
        .appearance: "테마 및 화면",
        .language: "언어",
        .typography: "글꼴 스타일",
        .background: "배경",
        .illustratedBackground: "일러스트 배경",
        .chooseStyle: "내 스타일 선택",
        .locationReminder: "위치 알림"
    ]
}
