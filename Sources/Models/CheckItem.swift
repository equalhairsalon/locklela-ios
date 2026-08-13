import Foundation

struct CheckItem: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var emoji: String
    var lastConfirmedAt: Date?

    init(
        id: UUID = UUID(),
        title: String,
        emoji: String,
        lastConfirmedAt: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.emoji = emoji
        self.lastConfirmedAt = lastConfirmedAt
    }
}
