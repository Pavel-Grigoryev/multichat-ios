import Foundation

protocol AccountStorage {
    func directory(for accountID: UUID) throws -> URL
}
