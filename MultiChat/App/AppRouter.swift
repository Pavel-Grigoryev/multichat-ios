import SwiftUI

struct AppRouter: View {
    let configuration: AppConfiguration

    var body: some View {
        Text(configuration.displayName)
            .font(.largeTitle.bold())
            .accessibilityAddTraits(.isHeader)
    }
}
