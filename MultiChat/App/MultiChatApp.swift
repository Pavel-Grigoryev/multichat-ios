import SwiftUI

@main
struct MultiChatApp: App {
    private let configuration = AppConfiguration()

    var body: some Scene {
        WindowGroup {
            AppRouter(configuration: configuration)
        }
    }
}
