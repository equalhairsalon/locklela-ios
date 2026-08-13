import Foundation
import UserNotifications

final class NotificationManager {
    static let shared = NotificationManager()

    private init() {}

    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .sound, .badge]
        ) { granted, error in
            if let error {
                print("Notification permission error:", error.localizedDescription)
            } else {
                print("Notification granted:", granted)
            }
        }
    }

    func sendExitReminder(placeName: String) {
        let content = UNMutableNotificationContent()
        content.title = "鎖了啦"
        content.body = "離開\(placeName)了嗎？門、瓦斯、鑰匙都好了嗎？"
        content.sound = .default

        let request = UNNotificationRequest(
            identifier: "exit-\(UUID().uuidString)",
            content: content,
            trigger: nil
        )

        UNUserNotificationCenter.current().add(request)
    }
}
