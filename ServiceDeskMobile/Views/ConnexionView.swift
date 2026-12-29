import SwiftUI

struct ConnexionView: View {
    let session: SessionViewModel

    @AppStorage("utilisateurConnecteID") private var utilisateurConnecteID = ""

    @State private var courriel = ""
    @State private var motDePasse = ""
    @State private var erreurConnexion = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("ServiceDesk Mobile")
                            .font(.largeTitle)
                            .bold()
                        Text("Suivi des demandes de support informatique")
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Connexion") {
                    TextField("Courriel", text: $courriel)
                    SecureField("Mot de passe", text: $motDePasse)

                    if erreurConnexion {
                        Text("Courriel ou mot de passe invalide.")
                            .foregroundStyle(.red)
                    }

                    Button("Se connecter") {
                        seConnecter()
                    }
                    .disabled(courriel.isEmpty || motDePasse.isEmpty)
                }

                Section {
                    NavigationLink("Créer un compte") {
                        InscriptionView(session: session)
                    }
                }
            }
            .navigationTitle("Connexion")
        }
    }

    private func seConnecter() {
        if let utilisateur = session.connecter(courriel: courriel, motDePasse: motDePasse) {
            utilisateurConnecteID = utilisateur.id.uuidString
        } else {
            erreurConnexion = true
        }
    }
}
