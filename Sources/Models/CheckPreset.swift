import Foundation

struct CheckPreset: Identifiable, Hashable {
    let id: String
    let title: String
    let emoji: String
    let completedVerb: String

    static let defaults: [CheckPreset] = [
        .init(id: "door", title: "門", emoji: "🔒", completedVerb: "鎖了"),
        .init(id: "gas", title: "瓦斯", emoji: "🔥", completedVerb: "關了"),
        .init(id: "pet", title: "毛孩", emoji: "🐾", completedVerb: "餵了"),
        .init(id: "keys", title: "鑰匙", emoji: "🔑", completedVerb: "帶了"),
        .init(id: "ac", title: "冷氣", emoji: "❄️", completedVerb: "關了"),
        .init(id: "window", title: "窗戶", emoji: "🪟", completedVerb: "關了"),
        .init(id: "medicine", title: "藥", emoji: "💊", completedVerb: "吃了"),
        .init(id: "plug", title: "電器", emoji: "🔌", completedVerb: "關了"),
        .init(id: "car", title: "車門", emoji: "🚗", completedVerb: "鎖了"),
        .init(id: "light", title: "燈", emoji: "💡", completedVerb: "關了"),
        .init(id: "wallet", title: "錢包", emoji: "👛", completedVerb: "帶了"),
        .init(id: "headphones", title: "耳機", emoji: "🎧", completedVerb: "帶了"),
        .init(id: "water", title: "澆水", emoji: "🌱", completedVerb: "澆了"),
        .init(id: "package", title: "包裹", emoji: "📦", completedVerb: "拿了")
    ]
}
