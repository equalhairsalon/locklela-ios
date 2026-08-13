import Foundation

struct CheckPreset: Identifiable, Hashable {
    let id: String
    let title: String
    let emoji: String
    let completedVerb: String
    let assetName: String

    static let defaults: [CheckPreset] = [
        .init(id:"door", title:"門", emoji:"🚪", completedVerb:"鎖了", assetName:"door_illustration"),
        .init(id:"gas", title:"瓦斯", emoji:"🔥", completedVerb:"關了", assetName:"gas_illustration"),
        .init(id:"pet", title:"毛孩", emoji:"🐾", completedVerb:"餵了", assetName:"pet_illustration"),
        .init(id:"keys", title:"鑰匙", emoji:"🔑", completedVerb:"帶了", assetName:"key_illustration"),
        .init(id:"ac", title:"冷氣", emoji:"❄️", completedVerb:"關了", assetName:"ac_illustration"),
        .init(id:"window", title:"窗戶", emoji:"🪟", completedVerb:"關了", assetName:"window_illustration"),
        .init(id:"medicine", title:"藥品", emoji:"💊", completedVerb:"吃了", assetName:"medicine_illustration"),
        .init(id:"plug", title:"電器", emoji:"🔌", completedVerb:"關了", assetName:"plug_illustration"),
        .init(id:"car", title:"車門", emoji:"🚗", completedVerb:"鎖了", assetName:"car_illustration"),
        .init(id:"light", title:"燈", emoji:"💡", completedVerb:"關了", assetName:"light_illustration"),
        .init(id:"wallet", title:"錢包", emoji:"👛", completedVerb:"帶了", assetName:"wallet_illustration"),
        .init(id:"headphones", title:"耳機", emoji:"🎧", completedVerb:"帶了", assetName:"headphones_illustration"),
        .init(id:"water", title:"植物", emoji:"🌿", completedVerb:"澆了", assetName:"plant_illustration"),
        .init(id:"package", title:"包裹", emoji:"📦", completedVerb:"拿了", assetName:"package_illustration")
    ]
}
