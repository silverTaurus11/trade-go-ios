import Foundation
import Combine

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published var assets: [Asset] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedAsset: Asset? = nil

    private let getAssets: GetAssetsUseCase
    private let watchlistStore: WatchlistStore
    private var cancellables = Set<AnyCancellable>()

    init(
        getAssets: GetAssetsUseCase = DIContainer.shared.getAssetsUseCase,
        watchlistStore: WatchlistStore = DIContainer.shared.watchlistStore
    ) {
        self.getAssets = getAssets
        self.watchlistStore = watchlistStore

        observeWebSocket()
    }

    func loadAssets() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let list = try await getAssets.execute(limit: 100)
            assets = list.sorted { $0.rank < $1.rank }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func toggleWatchlist(asset: Asset) {
        if watchlistStore.isInWatchlist(asset.id) {
            watchlistStore.removeFromWatchlist(asset.id)
        } else {
            watchlistStore.addToWatchlist(asset.id)
        }

        objectWillChange.send()
    }

    func isInWatchlist(_ id: String) -> Bool {
        watchlistStore.isInWatchlist(id)
    }

    private func observeWebSocket() {
       NotificationCenter.default.publisher(for: .wsDidReceive)
           .receive(on: DispatchQueue.main)
           .sink { [weak self] notification in
               guard let self,
                     let payload = notification.userInfo?["payload"] as? String,
                     let data = payload.data(using: .utf8),
                     let json = try? JSONSerialization.jsonObject(with: data) as? [String: String]
               else { return }

               for (id, priceStr) in json {
                   if let price = Double(priceStr),
                      let idx = self.assets.firstIndex(where: { $0.id == id }) {
                       self.assets[idx].priceUsd = price
                   }
               }
           }
           .store(in: &cancellables)
   }
}
