import SwiftUI

@main
struct TradeGoApp: App {
    @Environment(\.scenePhase) private var scenePhase
    
    init() {
        WebSocketManager.shared.connect(assets: "ALL")
    }

    var body: some Scene {
        WindowGroup {
            SplashView()
        }
        .onChange(of: scenePhase) { oldPhase, newPhase in
            switch newPhase {
            case .active:
                print("✅ App active")
            case .background:
                print("🛑 App background — closing WebSocket")
                WebSocketManager.shared.disconnect()
            case .inactive:
                print("⚪️ App inactive")
            @unknown default:
                break
            }
        }
    }
}
