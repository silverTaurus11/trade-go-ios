import Foundation

protocol GetAssetsUseCase {
    func execute(limit: Int) async throws -> [Asset]
}
