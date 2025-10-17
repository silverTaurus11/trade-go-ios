import Foundation

final class UserDefaultsWatchlistStore: WatchlistStore {
    private let key = "watchlist_assets"
    private let defaults = UserDefaults.standard

    func getWatchlist() -> [String] {
        defaults.stringArray(forKey: key) ?? []
    }
    func addToWatchlist(_ id: String) {
        var list = getWatchlist()
        if !list.contains(id) {
            list.append(id)
            defaults.set(list, forKey: key)
        }
    }
    func removeFromWatchlist(_ id: String) {
        var list = getWatchlist()
        list.removeAll { $0 == id }
        defaults.set(list, forKey: key)
    }
    func isInWatchlist(_ id: String) -> Bool {
        getWatchlist().contains(id)
    }
}
