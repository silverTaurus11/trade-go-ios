import Foundation

struct AssetHistoryResponse: Decodable {
    let data: [AssetHistoryDTO]
}

struct AssetHistoryDTO: Decodable {
    let priceUsd: String
    let time: Double
}
