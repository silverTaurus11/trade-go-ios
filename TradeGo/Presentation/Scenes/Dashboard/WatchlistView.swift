import SwiftUI

struct WatchlistView: View {
    @StateObject private var vm = DashboardViewModel()
    
    var body: some View {
        NavigationView {
            let watchlistAssets = vm.assets.filter {
                DIContainer.shared.watchlistStore.isInWatchlist($0.id)
            }
            
            Group {
                if watchlistAssets.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "star")
                            .font(.system(size: 48))
                            .foregroundColor(.gray)
                        
                        Text("empty_watchlist_title")
                            .font(.headline)
                        
                        Text("empty_watchlist_subtitle")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemGroupedBackground))
                } else {
                    List {
                        ForEach(watchlistAssets) { asset in
                            NavigationLink(
                                destination: DetailView(viewModel: DetailViewModel(asset: asset))
                            ) {
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text(asset.name)
                                            .font(.headline)
                                        Text(asset.symbol)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                    }
                                    Spacer()
                                    VStack(alignment: .trailing) {
                                        Text("\(asset.priceUsd, specifier: "%.4f")")
                                            .font(.subheadline)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle(Text("watchlist_title"))
            .task {
                await vm.loadAssets()
            }
        }
    }
}
