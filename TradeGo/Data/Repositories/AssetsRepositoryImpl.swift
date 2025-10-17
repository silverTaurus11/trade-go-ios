import Foundation

final class AssetsRepositoryImpl: AssetsRepository {
    private let api = APIClient.shared

    func fetchAssets(limit: Int = 50) async throws -> [Asset] {
        let resp: AssetsResponse = try await api.get("/assets", queryItems: [URLQueryItem(name: "limit", value: "\(limit)")])
        return resp.data.map { dto in
            Asset(
                id: dto.id,
                symbol: dto.symbol,
                name: dto.name,
                priceUsd: Double(dto.priceUsd ?? "0") ?? 0,
                changePercent24Hr: Double(dto.changePercent24Hr ?? "0") ?? 0,
                rank: Int(dto.rank ?? "0") ?? 0
            )
        }
    }
    
    func fetchAssetHistory(assetId: String, interval: String) async throws -> [PricePoint] {
        let response: AssetHistoryResponse = try await APIClient.shared.get(
            "/assets/\(assetId)/history",
            queryItems: [URLQueryItem(name: "interval", value: interval)]
        )

        return response.data.compactMap { dto in
            let date = Date(timeIntervalSince1970: dto.time / 1000)
            return PricePoint(date: date, priceUsd: Double(dto.priceUsd) ?? 0)
        }
    }

}
