import Foundation

final class GetAssetsUseCaseImpl: GetAssetsUseCase {
    private let repo: AssetsRepository
    init(repo: AssetsRepository) { self.repo = repo }
    func execute(limit: Int = 50) async throws -> [Asset] {
        try await repo.fetchAssets(limit: limit)
    }
}
