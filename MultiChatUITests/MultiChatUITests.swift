import XCTest

final class MultiChatUITests: XCTestCase {
    @MainActor
    func testLaunchShowsAppName() {
        let app = XCUIApplication()
        app.launch()

        let title = app.staticTexts["MultiChat"]
        XCTAssertTrue(title.waitForExistence(timeout: 5))
        XCTAssertTrue(title.isHittable)
    }
}
