import Foundation

final class DIContainer {
    static let shared = DIContainer()
    private init() {}

    // Data implementations
    lazy var assetsRepository: AssetsRepository = AssetsRepositoryImpl()
    lazy var watchlistStore: WatchlistStore = UserDefaultsWatchlistStore()

    // Use cases
    lazy var getAssetsUseCase: GetAssetsUseCase = GetAssetsUseCaseImpl(repo: assetsRepository)
    lazy var getAssetHistoryUseCase: GetAssetHistoryUseCase = GetAssetHistoryUseCaseImpl(repo: assetsRepository)
}
