# 💰 CryptoSwift — Real-Time Cryptocurrency Tracker (iOS)

A modern iOS application built with **SwiftUI**, **Clean Architecture**, and **CoinCap API v3**.  
CryptoSwift displays live cryptocurrency prices, historical charts, and supports a personalized **watchlist** — all powered by REST and WebSocket updates in real-time.

---

## 🧠 Features

| Feature | Description |
|----------|--------------|
| 🪙 **All Coins Dashboard** | Fetches top 100 cryptocurrencies from CoinCap REST API (v3). |
| ⭐ **Watchlist** | Add or remove your favorite coins; saved locally via `UserDefaults`. |
| 📈 **Detail View with Chart** | View real-time prices and historical data (hourly) with smooth line & area charts using `Charts` framework. |
| 🔄 **WebSocket Live Updates** | Auto-refresh prices in real-time using `wss://wss.coincap.io/prices?assets=ALL`. |
| 🧩 **Clean Architecture** | Clear separation of Data, Domain, and Presentation layers. |
| 🧱 **Dependency Injection** | Lightweight DI via `DIContainer`. |
| 💡 **Swift Concurrency** | Uses `async/await` for REST and structured concurrency for smooth UI. |

---

## ⚙️ Tech Stack

| Layer | Technology |
|-------|-------------|
| **UI Layer** | SwiftUI, Charts |
| **Architecture** | MVVM + Clean Architecture |
| **Data Handling** | URLSession + async/await |
| **WebSocket** | `URLSessionWebSocketTask` |
| **Dependency Injection** | Custom `DIContainer` |
| **Storage** | UserDefaults (for Watchlist) |
| **API** | [CoinCap REST v3](https://docs.coincap.io/) & WebSocket API |

---

## 🔑 API Configuration

### Base URL
```

[https://rest.coincap.io/v3](https://rest.coincap.io/v3)

```

### WebSocket Endpoint
```

wss://wss.coincap.io/prices?assets=ALL&apiKey=YOUR_API_KEY

````

### Bearer Token
Replace with your own key in **`APIClient.swift`**:
```swift
private let apiKey = "YOUR_COINCAP_API_KEY"
````

---
## 🔐 API Key Configuration — `Secrets.plist`

To keep your API key secure and out of source control, this project reads it from a local property list file (`Secrets.plist`).

### 🧩 Steps:

1. **Create the file**
   In Xcode, right-click your project root →  
   **New File → Property List → Name it `Secrets.plist`**

2. **Add a new key-value pair**
   | Key | Type | Value |
   |------|------|--------|
   | `COINCAP_API_KEY` | String | your_api_key_here |
---

## 🧪 Running the App

1. Clone the repository:

   ```bash
   git clone https://github.com/silverTaurus11/trade-go-ios.git
   cd trade-go-ios
   ```

2. Open the project:

   ```bash
   open TradeGo.xcodeproj
   ```

3. Update your CoinCap API Key:

   ```swift
   // In Data/Network/APIClient.swift
   private let apiKey = "YOUR_API_KEY"
   ```

4. Run on simulator or device:

   * Target: iOS 16.0+
   * Xcode: 15.0+

---

## 🧑‍💻 Author

**Gayuh Nurul Huda** (Senior iOS & Android Developer)

💼 Focused on clean architecture, reactive programming, and cross-platform development.

---

## 📄 License

This project is licensed under the MIT License.
See the [LICENSE](LICENSE) file for more details.

```
