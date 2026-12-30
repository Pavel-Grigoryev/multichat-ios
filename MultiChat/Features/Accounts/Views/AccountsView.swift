import SwiftUI

struct AccountsView: View {
    let onAddAccount: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label {
                Text("accounts.empty.title")
            } icon: {
                Image(systemName: "bubble.left.and.bubble.right.fill")
                    .symbolRenderingMode(.hierarchical)
                    .foregroundStyle(.teal)
            }
            .accessibilityIdentifier("accounts.empty.title")
        } description: {
            Text("accounts.empty.description")
                .accessibilityIdentifier("accounts.empty.description")
                .frame(maxWidth: 320)
        } actions: {
            Button(action: onAddAccount) {
                Label("accounts.add", systemImage: "plus")
                    .font(.headline)
                    .padding(.horizontal, 12)
            }
            .accessibilityIdentifier("accounts.add")
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .tint(Color(red: 0.0, green: 0.45, blue: 0.39))
        }
    }
}
