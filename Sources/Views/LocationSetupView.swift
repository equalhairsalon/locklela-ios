import SwiftUI
import CoreLocation

struct LocationSetupView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var store: AppStore
    @ObservedObject var locationManager: LocationManager

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("設定「我家」")
                    .font(.largeTitle.bold())

                Text("鎖了啦只用這個位置判斷你是否離開家。V1 不會把位置上傳到自己的伺服器。")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)

                Button {
                    locationManager.requestPermissions()
                    locationManager.requestCurrentLocation()
                } label: {
                    Label("使用我現在的位置", systemImage: "location.fill")
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .buttonStyle(.borderedProminent)

                if let location = locationManager.lastKnownLocation {
                    VStack(spacing: 8) {
                        Text("已取得位置")
                            .font(.headline)

                        Text(
                            "\(location.coordinate.latitude), \(location.coordinate.longitude)"
                        )
                        .font(.caption)
                        .foregroundStyle(.secondary)

                        Button("儲存為我家") {
                            let lat = location.coordinate.latitude
                            let lon = location.coordinate.longitude

                            store.updateHomeLocation(
                                latitude: lat,
                                longitude: lon
                            )

                            locationManager.monitorHome(
                                latitude: lat,
                                longitude: lon,
                                radius: store.home.radius
                            )

                            dismiss()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }

                if let error = locationManager.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.footnote)
                }

                Spacer()
            }
            .padding(24)
            .navigationTitle("位置")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
