import Foundation

@MainActor
final class AppStore: ObservableObject {
    @Published var home: Place {
        didSet { save() }
    }

    private let storageKey = "locklela.home.place.v1"

    init() {
        if
            let data = UserDefaults.standard.data(forKey: storageKey),
            let decoded = try? JSONDecoder().decode(Place.self, from: data)
        {
            self.home = decoded
        } else {
            self.home = Place(
                name: "我家",
                emoji: "🏠",
                items: [
                    CheckItem(title: "門", emoji: "🔒"),
                    CheckItem(title: "瓦斯", emoji: "🔥"),
                    CheckItem(title: "鑰匙", emoji: "🔑")
                ]
            )
        }
    }

    func confirm(itemID: UUID) {
        guard let index = home.items.firstIndex(where: { $0.id == itemID }) else {
            return
        }
        home.items[index].lastConfirmedAt = Date()
    }

    func updateHomeLocation(latitude: Double, longitude: Double) {
        home.latitude = latitude
        home.longitude = longitude
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(home) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
