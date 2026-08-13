# 鎖了啦 v0.1

這是「鎖了啦」第一版正式原始碼骨架。

## V1 只做這些

- 免費 1 個地點：我家
- 預設 3 個確認格：
  - 🔒 門
  - 🔥 瓦斯
  - 🔑 鑰匙
- 點一下即留下「最後確認時間」
- 設定家的位置
- 離開家時，使用 iOS Geofence 觸發本機通知
- 所有核心資料存在手機本機
- 第一版不需要自己的伺服器

## 現在這台 2015 iMac 可以做什麼

你可以用 VS Code：
1. 編輯所有 `.swift` 原始碼
2. 用 Git / GitHub 保存版本
3. 跟 ChatGPT 一起持續修改檔案
4. 完成 UI 與邏輯設計

目前這台 Big Sur 不適合負責最後 App Store Build。
真正準備 TestFlight 時，再使用支援最新 Xcode 的 Mac 或雲端 macOS runner。

## 建議 GitHub Repository 名稱

`locklela-ios`

不要跟 Hair Salon Pro 放在一起，這是完全獨立專案。

## 專案資料夾

```text
鎖了啦_v0.1_source/
├── README_開始這裡.md
├── Docs/
│   ├── PRODUCT_SCOPE.md
│   └── APPLE_SETUP_NOTES.md
└── Sources/
    ├── LockLeLaApp.swift
    ├── Models/
    │   ├── CheckItem.swift
    │   └── Place.swift
    ├── Services/
    │   ├── LocationManager.swift
    │   └── NotificationManager.swift
    ├── Store/
    │   └── AppStore.swift
    └── Views/
        ├── HomeView.swift
        ├── CheckCardView.swift
        └── LocationSetupView.swift
```

## 正式建立 Xcode Project 時

建立：
- App Name: 鎖了啦
- Product Name: LockLeLa
- Interface: SwiftUI
- Language: Swift
- Deployment Target: 先以 iOS 17+ 規劃

再把 `Sources/` 內 Swift 檔案加入 Xcode project。

## 下一版 V0.2

等 V0.1 UI 確認後才做：
- 首次使用導覽
- 更年輕的視覺設計
- 自訂卡片顏色
- 自訂確認格
- Unlimited 鎖定入口（先不串付款）
