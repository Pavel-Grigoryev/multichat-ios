import Foundation

struct AppConfiguration {
    let displayName: String
    let accountStorage: any AccountStorage

    init(bundle: Bundle = .main, accountStorage: any AccountStorage = LocalAccountStorage()) {
        displayName = bundle.object(forInfoDictionaryKey: "CFBundleDisplayName") as? String ?? "MultiChat"
        self.accountStorage = accountStorage
    }
}
