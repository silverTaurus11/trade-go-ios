import Foundation

final class WebSocketManager: NSObject, ObservableObject {
    static let shared = WebSocketManager()

    private var webSocketTask: URLSessionWebSocketTask?
    private var urlSession: URLSession!
    private(set) var isConnected = false

    let apiKey = loadConfig()?["COINCAP_API_KEY"] ?? ""
        
    private let baseURL = "wss://wss.coincap.io/prices"

    private override init() {
        super.init()
        let configuration = URLSessionConfiguration.default
        urlSession = URLSession(configuration: configuration, delegate: self, delegateQueue: nil)
    }

    func connect(assets: String = "ALL") {
        guard !isConnected else { return }

        let urlString = "\(baseURL)?assets=\(assets)&apiKey=\(apiKey)"
        guard let url = URL(string: urlString) else {
            print("❌ Invalid WebSocket URL")
            return
        }

        webSocketTask = urlSession.webSocketTask(with: url)
        webSocketTask?.resume()
        isConnected = true

        print("🔌 WebSocket connected to \(urlString)")
        listen()
    }

    func disconnect() {
        guard isConnected else { return }
        webSocketTask?.cancel(with: .goingAway, reason: nil)
        isConnected = false
        print("🔴 WebSocket disconnected")
    }

    private func reconnect(after delay: TimeInterval = 3.0) {
        print("♻️ Reconnecting in \(delay)s...")
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            self.connect()
        }
    }

    private func listen() {
        webSocketTask?.receive { [weak self] result in
            guard let self else { return }

            switch result {
            case .failure(let error):
                print("⚠️ WebSocket error:", error)
                DispatchQueue.main.async {
                    self.isConnected = false
                }
                self.reconnect()

            case .success(let message):
                switch message {
                case .string(let text):
                    DispatchQueue.main.async {
                        NotificationCenter.default.post(
                            name: .wsDidReceive,
                            object: nil,
                            userInfo: ["payload": text]
                        )
                    }

                case .data(let data):
                    if let text = String(data: data, encoding: .utf8) {
                        DispatchQueue.main.async {
                            NotificationCenter.default.post(
                                name: .wsDidReceive,
                                object: nil,
                                userInfo: ["payload": text]
                            )
                        }
                    }

                @unknown default:
                    break
                }

                self.listen()
            }
        }
    }
}

extension WebSocketManager: URLSessionWebSocketDelegate {
    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocketTask, didCloseWith closeCode: URLSessionWebSocketTask.CloseCode, reason: Data?) {
        isConnected = false
        print("🔴 WebSocket closed with code \(closeCode.rawValue)")
        reconnect()
    }
}

extension Notification.Name {
    static let wsDidReceive = Notification.Name("wsDidReceive")
}
