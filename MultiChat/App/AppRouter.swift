import SwiftUI

struct AppRouter: View {
    let configuration: AppConfiguration
    @State private var isConnecting = false

    var body: some View {
        NavigationStack {
            AccountsView {
                isConnecting = true
            }
            .navigationTitle(configuration.displayName)
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $isConnecting) {
                AccountConnectionView()
            }
        }
    }
}
