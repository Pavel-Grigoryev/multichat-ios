import XCTest

final class MultiChatUITests: XCTestCase {
    @MainActor
    func testEmptyAccountsAndReturnFromConnection() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()

        let isRussian = Bundle.preferredLocalizations(from: ["en", "ru"]).first == "ru"
        let navigation = app.navigationBars.firstMatch
        let title = navigation.staticTexts.firstMatch
        let emptyState = app.staticTexts["accounts.empty.title"]
        let addAccount = app.buttons["accounts.add"]
        let connection = app.staticTexts["connection.title"]

        defer { XCUIDevice.shared.orientation = .portrait }

        for orientation in [UIDeviceOrientation.portrait, .landscapeLeft] {
            XCUIDevice.shared.orientation = orientation
            XCTAssertTrue(title.waitForExistence(timeout: 5))
            XCTAssertEqual(title.label, "MultiChat")
            XCTAssertTrue(title.isHittable)
            XCTAssertTrue(emptyState.waitForExistence(timeout: 5))
            XCTAssertEqual(emptyState.label, isRussian ? "Нет подключённых аккаунтов" : "No connected accounts")
            XCTAssertEqual(
                app.staticTexts["accounts.empty.description"].label,
                isRussian ? "Добавьте аккаунт WhatsApp, чтобы открыть список чатов." : "Add a WhatsApp account to see your chats."
            )
            XCTAssertEqual(app.cells.count, 0)
            XCTAssertEqual(addAccount.label, isRussian ? "Добавить аккаунт" : "Add Account")
            XCTAssertTrue(addAccount.isHittable)
            addAccount.tap()

            XCTAssertTrue(connection.waitForExistence(timeout: 5))
            XCTAssertEqual(title.label, isRussian ? "Подключение аккаунта" : "Link Account")
            XCTAssertEqual(connection.label, isRussian ? "Откройте WhatsApp на телефоне" : "Open WhatsApp on your phone")
            XCTAssertEqual(
                app.staticTexts["connection.instructions"].label,
                isRussian
                    ? "В настройках WhatsApp выберите «Связанные устройства», затем «Привязка устройства»."
                    : "In WhatsApp settings, tap Linked Devices, then Link a Device."
            )
            XCTAssertFalse(emptyState.exists)
            navigation.buttons.firstMatch.tap()

            XCTAssertTrue(emptyState.waitForExistence(timeout: 5))
            XCTAssertFalse(connection.exists)
            XCTAssertTrue(addAccount.isHittable)
            XCTAssertEqual(app.cells.count, 0)
        }
    }
}
