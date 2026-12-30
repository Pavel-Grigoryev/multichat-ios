import Foundation

struct LocalAccountStorage: AccountStorage {
    private let root: URL

    init(root: URL = .applicationSupportDirectory) {
        self.root = root.appending(path: "Accounts", directoryHint: .isDirectory)
    }

    func directory(for accountID: UUID) throws -> URL {
        let directory = root.appending(path: accountID.uuidString, directoryHint: .isDirectory)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        return directory
    }
}
