import Foundation

protocol GetAssetHistoryUseCase {
    func execute(assetId: String, interval: String) async throws -> [PricePoint]
}
