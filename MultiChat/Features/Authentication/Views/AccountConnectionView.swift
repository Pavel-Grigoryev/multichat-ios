import SwiftUI

struct AccountConnectionView: View {
    var body: some View {
        ContentUnavailableView {
            Label {
                Text("connection.title")
            } icon: {
                Image(systemName: "iphone")
                    .foregroundStyle(.teal)
            }
            .accessibilityIdentifier("connection.title")
        } description: {
            Text("connection.instructions")
                .accessibilityIdentifier("connection.instructions")
                .frame(maxWidth: 340)
        }
        .navigationTitle("connection.navigationTitle")
        .navigationBarTitleDisplayMode(.inline)
    }
}
