import SwiftUI
import Charts

struct DetailView: View {
    @StateObject var viewModel: DetailViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(viewModel.asset.name)
                            .font(.title2).bold()
                        Text(viewModel.asset.symbol.uppercased())
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 4) {
                        Text(viewModel.asset.priceUsd, format: .number.precision(.fractionLength(4)))
                            .font(.title3)
                            .bold()
                        Text("\(viewModel.asset.changePercent24Hr, specifier: "%.2f")%")
                            .font(.subheadline)
                            .foregroundColor(viewModel.asset.changePercent24Hr >= 0 ? .green : .red)
                    }
                }
                .padding(.horizontal)

                Divider()

                if viewModel.isLoading {
                    VStack {
                        ProgressView()
                        Text("Loading historical data...")
                            .foregroundColor(.secondary)
                            .font(.subheadline)
                    }
                    .frame(height: 240)
                } else if !viewModel.pricePoints.isEmpty {
                    Chart {
                        ForEach(viewModel.pricePoints) { point in
                            LineMark(
                                x: .value("Time", point.date),
                                y: .value("Price", point.priceUsd)
                            )
                            .interpolationMethod(.catmullRom)
                        }
                    }
                    .chartYScale(domain: .automatic(includesZero: false))
                    .chartXAxis {
                        AxisMarks(position: .bottom, values: .automatic) { value in
                            if value.index == 0 || value.index == viewModel.pricePoints.count - 1 {
                                AxisGridLine()
                                AxisValueLabel(format: .dateTime.hour().minute())
                            }
                        }
                    }
                    .chartYAxis {
                        AxisMarks(position: .leading)
                    }
                    .frame(height: 600)
                    .padding(.horizontal)
                    .animation(.easeInOut(duration: 0.3), value: viewModel.pricePoints.last?.date)
                } else if let error = viewModel.errorMessage {
                    VStack {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.largeTitle)
                            .foregroundColor(.orange)
                        Text("Error: \(error)")
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 40)
                } else {
                    Text("No historical data available.")
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 240)
                }

                Spacer()
            }
            .padding(.vertical, 16)
        }
        .navigationTitle(viewModel.asset.symbol.uppercased())
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.fetchHistory()
        }
    }
}
