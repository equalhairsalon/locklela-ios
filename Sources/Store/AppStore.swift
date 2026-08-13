import Foundation

@MainActor
final class AppStore: ObservableObject {
    @Published var home: Place {
        didSet { saveHome() }
    }

    @Published var preferences: AppPreferences {
        didSet { savePreferences() }
    }

    private let homeStorageKey = "locklela.home.place.v1"
    private let preferencesStorageKey = "locklela.preferences.v1"

    init() {
        if
            let data = UserDefaults.standard.data(forKey: homeStorageKey),
            let decoded = try? JSONDecoder().decode(Place.self, from: data)
        {
            self.home = decoded
        } else {
            self.home = Place(
                name: "我家",
                emoji: "🏠",
                items: [
                    CheckItem(title: "門", emoji: "🚪", completedVerb: "鎖了", assetName: "door_illustration"),
                    CheckItem(title: "瓦斯", emoji: "🔥", completedVerb: "關了", assetName: "gas_illustration"),
                    CheckItem(title: "毛孩", emoji: "🐾", completedVerb: "餵了", assetName: "pet_illustration")
                ]
            )
        }

        if
            let data = UserDefaults.standard.data(forKey: preferencesStorageKey),
            let decoded = try? JSONDecoder().decode(AppPreferences.self, from: data)
        {
            self.preferences = decoded
        } else {
            self.preferences = AppPreferences()
        }
    }

    func text(_ key: LocklelaTextKey) -> String {
        LocklelaText.value(key, language: preferences.language)
    }

    func confirm(itemID: UUID) {
        guard let index = home.items.firstIndex(where: { $0.id == itemID }) else {
            return
        }
        home.items[index].lastConfirmedAt = Date()
    }

    func replaceFreeItems(with presets: [CheckPreset]) {
        let selected = Array(presets.prefix(3))
        guard selected.count == 3 else { return }

        home.items = selected.map {
            CheckItem(
                title: $0.title,
                emoji: $0.emoji,
                completedVerb: $0.completedVerb,
                assetName: $0.assetName
            )
        }
    }

    func replaceFreeItem(at index: Int, with preset: CheckPreset) {
        guard home.items.indices.contains(index) else { return }

        home.items[index] = CheckItem(
            title: preset.title,
            emoji: preset.emoji,
            completedVerb: preset.completedVerb,
            assetName: preset.assetName
        )
    }

    func replaceFreeItem(
        at index: Int,
        customTitle: String,
        emoji: String,
        completedVerb: String
    ) {
        guard home.items.indices.contains(index) else { return }

        let cleanedTitle = customTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanedVerb = completedVerb.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanedTitle.isEmpty else { return }

        home.items[index] = CheckItem(
            title: cleanedTitle,
            emoji: emoji.isEmpty ? "✓" : emoji,
            completedVerb: cleanedVerb.isEmpty ? "好了" : cleanedVerb
        )
    }

    func updateHomeLocation(latitude: Double, longitude: Double) {
        home.latitude = latitude
        home.longitude = longitude
    }

    private func saveHome() {
        guard let data = try? JSONEncoder().encode(home) else { return }
        UserDefaults.standard.set(data, forKey: homeStorageKey)
    }

    private func savePreferences() {
        guard let data = try? JSONEncoder().encode(preferences) else { return }
        UserDefaults.standard.set(data, forKey: preferencesStorageKey)
    }
}
