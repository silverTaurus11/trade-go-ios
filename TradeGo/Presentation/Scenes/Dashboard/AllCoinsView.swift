import SwiftUI

struct AllCoinsView: View {
    @StateObject private var vm = DashboardViewModel()

    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.assets) { asset in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(asset.name)
                                .font(.headline)
                            Text(asset.symbol)
                                .font(.subheadline)
                        }
                        Spacer()
                        VStack(alignment: .trailing) {
                            Text("\(asset.priceUsd, specifier: "%.4f")")
                            Text("\(asset.changePercent24Hr, specifier: "%.2f")%")
                                .foregroundColor(asset.changePercent24Hr >= 0 ? .green : .red)
                        }
                        Button {
                            vm.toggleWatchlist(asset: asset)
                        } label: {
                            Image(systemName: DIContainer.shared.watchlistStore.isInWatchlist(asset.id) ? "star.fill" : "star")
                        }
                        .buttonStyle(.borderless)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        vm.selectedAsset = asset
                    }
                }
            }
            .navigationDestination(item: $vm.selectedAsset) { asset in
                DetailView(viewModel: DetailViewModel(asset: asset))
            }
            .navigationTitle("tab_all")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    if vm.isLoading { ProgressView() }
                }
            }
            .task {
                await vm.loadAssets()
            }
            .alert(item: Binding(
                get: { vm.errorMessage.map { AlertError(message: $0) } },
                set: { _ in vm.errorMessage = nil }
            )) { alertErr in
                Alert(title: Text("Error"), message: Text(alertErr.message))
            }
        }
    }
}

struct AlertError: Identifiable {
    let id = UUID()
    let message: String
}
