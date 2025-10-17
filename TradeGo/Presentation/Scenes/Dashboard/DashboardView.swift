import SwiftUI

struct DashboardView: View {
    var body: some View {
        TabView {
            AllCoinsView()
                .tabItem { Label("tab_all", systemImage: "list.bullet") }
            WatchlistView()
                .tabItem { Label("tab_watchlist", systemImage: "star") }
        }
    }
}
