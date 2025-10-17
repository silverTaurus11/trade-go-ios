import Foundation
import Combine

@MainActor
final class DetailViewModel: ObservableObject {
    @Published var asset: Asset
    @Published var pricePoints: [PricePoint] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private var cancellables = Set<AnyCancellable>()

    private let getHistoryUseCase: GetAssetHistoryUseCase

    init(
        asset: Asset,
        getHistoryUseCase: GetAssetHistoryUseCase = DIContainer.shared.getAssetHistoryUseCase
    ) {
        self.asset = asset
        self.getHistoryUseCase = getHistoryUseCase

        observeWebSocket()

        Task {
            await fetchHistory()
        }
    }

    func fetchHistory() async {
        isLoading = true
        defer { isLoading = false }

        do {
            pricePoints = try await getHistoryUseCase.execute(assetId: asset.id, interval: "h1")
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    private func observeWebSocket() {
        NotificationCenter.default.publisher(for: .wsDidReceive)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] notification in
                guard let self,
                      let payload = notification.userInfo?["payload"] as? String,
                      let data = payload.data(using: .utf8),
                      let json = try? JSONSerialization.jsonObject(with: data) as? [String: String],
                      let priceStr = json[self.asset.id],
                      let price = Double(priceStr)
                else { return }

                self.asset.priceUsd = price
                let newPoint = PricePoint(date: Date(), priceUsd: price)
                self.pricePoints.append(newPoint)

                if self.pricePoints.count > 200 {
                    self.pricePoints.removeFirst(self.pricePoints.count - 200)
                }
            }
            .store(in: &cancellables)
    }
}
