import XCTest

@testable import MultiChat

final class LocalAccountStorageTests: XCTestCase {
    func testAccountsHaveSeparateDirectoriesAcrossStorageInstances() throws {
        let root = FileManager.default.temporaryDirectory.appending(path: UUID().uuidString)
        addTeardownBlock {
            try FileManager.default.removeItem(at: root)
        }

        let configuration = AppConfiguration(accountStorage: LocalAccountStorage(root: root))
        let storage = configuration.accountStorage
        let accountID = UUID()
        let first = try storage.directory(for: accountID)
        let second = try storage.directory(for: UUID())
        let content = Data([1])
        try content.write(to: first.appending(path: "marker"))

        let reopened = try LocalAccountStorage(root: root).directory(for: accountID)
        XCTAssertEqual(try Data(contentsOf: reopened.appending(path: "marker")), content)
        XCTAssertTrue(try FileManager.default.contentsOfDirectory(atPath: second.path).isEmpty)
    }
}
