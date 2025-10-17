import Foundation

protocol WatchlistStore {
    func getWatchlist() -> [String]
    func addToWatchlist(_ id: String)
    func removeFromWatchlist(_ id: String)
    func isInWatchlist(_ id: String) -> Bool
}
