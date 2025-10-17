import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    var body: some View {
        ZStack {
            Color(.systemBackground).edgesIgnoringSafeArea(.all)
            VStack {
                Image(systemName: "bitcoinsign.circle.fill")
                    .font(.system(size: 80))
                Text("Trage Go")
                    .font(.largeTitle).bold()
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                isActive = true
            }
        }
        .fullScreenCover(isPresented: $isActive) {
            DashboardView()
        }
    }
}
