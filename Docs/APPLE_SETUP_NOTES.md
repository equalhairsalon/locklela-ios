# Apple / Xcode 設定備忘

正式 Xcode Project 需要在 Info.plist 或 Target 設定加入位置權限說明：

- NSLocationWhenInUseUsageDescription
  - 鎖了啦需要使用位置，讓你設定重要地點。

- NSLocationAlwaysAndWhenInUseUsageDescription
  - 鎖了啦需要在你離開設定地點時提醒你完成確認。

通知權限會由程式在首次使用時要求。

## Geofence 注意

iOS 的地理圍欄不是「跨出家門 1 公尺就立刻觸發」。
實際觸發會受 GPS、Wi-Fi、基地台、系統節電策略影響。

V1 先預設半徑 150 公尺。
正式測試時可調整。

## 隱私原則

V1：
- 不上傳使用者位置
- 不建立帳號
- 不需要自己的 server
- 所有確認資料存在手機本機
