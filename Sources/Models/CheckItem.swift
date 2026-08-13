import Foundation

struct CheckItem: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var emoji: String
    var completedVerb: String
    var lastConfirmedAt: Date?

    init(
        id: UUID = UUID(),
        title: String,
        emoji: String,
        completedVerb: String = "好了",
        lastConfirmedAt: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.emoji = emoji
        self.completedVerb = completedVerb
        self.lastConfirmedAt = lastConfirmedAt
    }
}
