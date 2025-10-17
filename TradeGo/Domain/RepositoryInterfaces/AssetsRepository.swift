import Foundation

protocol AssetsRepository {
    func fetchAssets(limit: Int) async throws -> [Asset]
    func fetchAssetHistory(assetId: String, interval: String) async throws -> [PricePoint]
}
