import SwiftUI

struct AccountConnectionView: View {
    var body: some View {
        ContentUnavailableView {
            Label {
                Text("Откройте WhatsApp на телефоне")
            } icon: {
                Image(systemName: "iphone")
                    .foregroundStyle(.teal)
            }
        } description: {
            Text("В настройках WhatsApp выберите «Связанные устройства», затем «Привязка устройства».")
                .frame(maxWidth: 340)
        }
        .navigationTitle("Подключение аккаунта")
        .navigationBarTitleDisplayMode(.inline)
    }
}
