import SwiftUI

@main
struct LockLeLaApp: App {
    @StateObject private var store = AppStore()
    @StateObject private var locationManager = LocationManager()

    init() {
        NotificationManager.shared.requestAuthorization()
    }

    var body: some Scene {
        WindowGroup {
            HomeView(
                store: store,
                locationManager: locationManager
            )
        }
    }
}
