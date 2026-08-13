import Foundation
import CoreLocation

final class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined
    @Published var lastKnownLocation: CLLocation?
    @Published var errorMessage: String?

    private let manager = CLLocationManager()
    private let regionIdentifier = "locklela.home.region"

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
        authorizationStatus = manager.authorizationStatus
    }

    func requestPermissions() {
        manager.requestAlwaysAuthorization()
    }

    func requestCurrentLocation() {
        manager.requestLocation()
    }

    func monitorHome(latitude: Double, longitude: Double, radius: Double = 150) {
        stopMonitoringHome()

        guard CLLocationManager.isMonitoringAvailable(
            for: CLCircularRegion.self
        ) else {
            errorMessage = "這台裝置目前不支援地理圍欄。"
            return
        }

        let center = CLLocationCoordinate2D(
            latitude: latitude,
            longitude: longitude
        )

        let safeRadius = min(radius, manager.maximumRegionMonitoringDistance)

        let region = CLCircularRegion(
            center: center,
            radius: safeRadius,
            identifier: regionIdentifier
        )

        region.notifyOnEntry = false
        region.notifyOnExit = true

        manager.startMonitoring(for: region)
    }

    func stopMonitoringHome() {
        for region in manager.monitoredRegions
        where region.identifier == regionIdentifier {
            manager.stopMonitoring(for: region)
        }
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        DispatchQueue.main.async {
            self.authorizationStatus = manager.authorizationStatus
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        guard let latest = locations.last else { return }

        DispatchQueue.main.async {
            self.lastKnownLocation = latest
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {
        DispatchQueue.main.async {
            self.errorMessage = error.localizedDescription
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didExitRegion region: CLRegion
    ) {
        guard region.identifier == regionIdentifier else { return }
        NotificationManager.shared.sendExitReminder(placeName: "我家")
    }
}
