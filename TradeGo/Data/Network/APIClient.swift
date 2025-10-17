import Foundation

enum APIError: Error, LocalizedError {
    case invalidURL
    case requestFailed(Error)
    case invalidResponse
    case decodingError(Error)
    case serverError(Int)
    case unauthorized

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL"
        case .requestFailed(let err): return "Request failed: \(err.localizedDescription)"
        case .invalidResponse: return "Invalid server response"
        case .decodingError(let err): return "Failed to decode: \(err.localizedDescription)"
        case .serverError(let code): return "Server error (\(code))"
        case .unauthorized: return "Unauthorized – invalid or missing token"
        }
    }
}

final class APIClient {
    static let shared = APIClient()

    private init() {}

    private let baseURL = URL(string: "https://rest.coincap.io/v3")!

    private let apiKey = loadConfig()?["COINCAP_API_KEY"] ?? ""

    func get<T: Decodable>(
        _ path: String,
        queryItems: [URLQueryItem]? = nil
    ) async throws -> T {
        var comp = URLComponents(url: baseURL.appendingPathComponent(path), resolvingAgainstBaseURL: false)!
        comp.queryItems = queryItems
        guard let url = comp.url else { throw APIError.invalidURL }

        var req = URLRequest(url: url)
        req.httpMethod = "GET"
        req.setValue("application/json", forHTTPHeaderField: "Accept")
        req.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")

        do {
            let (data, response) = try await URLSession.shared.data(for: req)
            guard let http = response as? HTTPURLResponse else { throw APIError.invalidResponse }

            switch http.statusCode {
            case 200...299:
                do {
                    let decoded = try JSONDecoder().decode(T.self, from: data)
                    return decoded
                } catch {
                    throw APIError.decodingError(error)
                }
            case 401:
                throw APIError.unauthorized
            default:
                throw APIError.serverError(http.statusCode)
            }

        } catch {
            throw APIError.requestFailed(error)
        }
    }
}
