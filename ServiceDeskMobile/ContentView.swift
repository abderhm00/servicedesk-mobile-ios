import SwiftUI

struct ContentView: View {
    @AppStorage("utilisateurConnecteID") private var utilisateurConnecteID = ""
    @State private var session = SessionViewModel()

    var body: some View {
        if let utilisateur = session.utilisateur(avecId: utilisateurConnecteID) {
            MainTabView(utilisateur: utilisateur, session: session)
        } else {
            ConnexionView(session: session)
        }
    }
}
