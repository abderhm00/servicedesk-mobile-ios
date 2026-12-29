import SwiftUI

struct ParametresView: View {
    let tickets: TicketsViewModel
    let session: SessionViewModel
    let utilisateur: Utilisateur

    @AppStorage("modeSombre") private var modeSombre = false
    @AppStorage("langue") private var langue: LangueApp = .francais
    @AppStorage("utilisateurConnecteID") private var utilisateurConnecteID = ""

    @State private var confirmerReinitialisation = false

    var body: some View {
        Form {
            Section("Profil") {
                NavigationLink {
                    ProfilView(session: session, utilisateur: utilisateur)
                } label: {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(utilisateur.prenom + " " + utilisateur.nom)
                        Text(utilisateur.courriel)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            Section("Apparence") {
                Toggle("Mode sombre", isOn: $modeSombre)
            }

            Section("Langue") {
                Picker("Langue", selection: $langue) {
                    ForEach(LangueApp.allCases) { valeur in
                        Text(valeur.titre)
                            .tag(valeur)
                    }
                }
            }

            Section("Données") {
                HStack {
                    Text("Tickets enregistrés")
                    Spacer()
                    Text("\(tickets.nombreTotal)")
                }

                Button("Réinitialiser les données", role: .destructive) {
                    confirmerReinitialisation = true
                }
            }

            if tickets.erreurSauvegarde || session.erreurSauvegarde {
                Section("Enregistrement") {
                    Text("Une sauvegarde a échoué.")
                        .foregroundStyle(.red)
                }
            }

            Section("Compte") {
                Button("Déconnexion", role: .destructive) {
                    // Supprime seulement la session active : le compte et les demandes sont conservés.
                    utilisateurConnecteID = ""
                }
            }
        }
        .navigationTitle("Paramètres")
        .confirmationDialog("Réinitialiser vos tickets ?", isPresented: $confirmerReinitialisation) {
            Button("Réinitialiser", role: .destructive) {
                tickets.reinitialiser()
            }
            Button("Annuler", role: .cancel) {
            }
        } message: {
            Text("Vos tickets actuels seront remplacés par les 12 tickets de démonstration.")
        }
    }
}
