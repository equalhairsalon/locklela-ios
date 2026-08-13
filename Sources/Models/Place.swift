import Foundation
import CoreLocation

struct Place: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var emoji: String
    var latitude: Double?
    var longitude: Double?
    var radius: Double
    var items: [CheckItem]

    init(
        id: UUID = UUID(),
        name: String,
        emoji: String,
        latitude: Double? = nil,
        longitude: Double? = nil,
        radius: Double = 150,
        items: [CheckItem]
    ) {
        self.id = id
        self.name = name
        self.emoji = emoji
        self.latitude = latitude
        self.longitude = longitude
        self.radius = radius
        self.items = items
    }

    var coordinate: CLLocationCoordinate2D? {
        guard let latitude, let longitude else { return nil }
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
