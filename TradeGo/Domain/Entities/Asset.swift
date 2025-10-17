import Foundation

struct Asset: Identifiable, Equatable, Hashable {
    let id: String
    let symbol: String
    let name: String
    var priceUsd: Double
    var changePercent24Hr: Double
    let rank: Int
}
