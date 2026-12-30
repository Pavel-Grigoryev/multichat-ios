import SwiftUI

struct AccountsView: View {
    let onAddAccount: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label {
                Text("Нет подключённых аккаунтов")
            } icon: {
                Image(systemName: "bubble.left.and.bubble.right.fill")
                    .symbolRenderingMode(.hierarchical)
                    .foregroundStyle(.teal)
            }
        } description: {
            Text("Добавьте аккаунт WhatsApp, чтобы открыть список чатов.")
                .frame(maxWidth: 320)
        } actions: {
            Button(action: onAddAccount) {
                Label("Добавить аккаунт", systemImage: "plus")
                    .font(.headline)
                    .padding(.horizontal, 12)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .tint(Color(red: 0.0, green: 0.45, blue: 0.39))
        }
    }
}
