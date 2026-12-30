import XCTest

final class MultiChatUITests: XCTestCase {
    @MainActor
    func testEmptyAccountsAndReturnFromConnection() {
        let app = XCUIApplication()
        app.launch()

        let title = app.staticTexts["MultiChat"]
        let emptyState = app.staticTexts["Нет подключённых аккаунтов"]
        let addAccount = app.buttons["Добавить аккаунт"]
        let connection = app.navigationBars["Подключение аккаунта"]

        defer { XCUIDevice.shared.orientation = .portrait }

        for orientation in [UIDeviceOrientation.portrait, .landscapeLeft] {
            XCUIDevice.shared.orientation = orientation
            XCTAssertTrue(title.waitForExistence(timeout: 5))
            XCTAssertTrue(title.isHittable)
            XCTAssertTrue(emptyState.waitForExistence(timeout: 5))
            XCTAssertEqual(app.cells.count, 0)
            XCTAssertTrue(addAccount.isHittable)
            addAccount.tap()

            XCTAssertTrue(connection.waitForExistence(timeout: 5))
            XCTAssertFalse(emptyState.exists)
            connection.buttons.firstMatch.tap()

            XCTAssertTrue(emptyState.waitForExistence(timeout: 5))
            XCTAssertFalse(connection.exists)
            XCTAssertTrue(addAccount.isHittable)
            XCTAssertEqual(app.cells.count, 0)
        }
    }
}
