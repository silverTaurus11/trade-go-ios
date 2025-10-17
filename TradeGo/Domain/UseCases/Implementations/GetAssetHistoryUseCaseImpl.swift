import Foundation

final class GetAssetHistoryUseCaseImpl: GetAssetHistoryUseCase {
    private let repo: AssetsRepository

    init(repo: AssetsRepository) {
        self.repo = repo
    }

    func execute(assetId: String, interval: String = "h1") async throws -> [PricePoint] {
        try await repo.fetchAssetHistory(assetId: assetId, interval: interval)
    }
}
