import Foundation

struct AssetsResponse: Decodable {
    let data: [AssetDTO]
    let timestamp: Int?
}

struct AssetDTO: Decodable {
    let id: String
    let rank: String?
    let symbol: String
    let name: String
    let supply: String?
    let maxSupply: String?
    let marketCapUsd: String?
    let volumeUsd24Hr: String?
    let priceUsd: String?
    let changePercent24Hr: String?
}
