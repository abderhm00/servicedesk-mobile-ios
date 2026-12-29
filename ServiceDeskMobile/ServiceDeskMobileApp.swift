import SwiftUI

@main
struct ServiceDeskMobileApp: App {
    @AppStorage("langue") private var langue: LangueApp = .francais
    @AppStorage("modeSombre") private var modeSombre = false

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.locale, Locale(identifier: langue.localeIdentifier))
                .preferredColorScheme(modeSombre ? .dark : .light)
        }
    }
}
