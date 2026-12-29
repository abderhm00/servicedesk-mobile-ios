import SwiftUI

struct ProfilView: View {
    let session: SessionViewModel
    let utilisateur: Utilisateur

    @State private var prenom: String
    @State private var nom: String
    @State private var profilEnregistre = false
    @State private var afficherMotDePasse = false

    init(session: SessionViewModel, utilisateur: Utilisateur) {
        self.session = session
        self.utilisateur = utilisateur
        _prenom = State(initialValue: utilisateur.prenom)
        _nom = State(initialValue: utilisateur.nom)
    }

    var profilValide: Bool {
        !estVide(prenom) && !estVide(nom)
    }

    var body: some View {
        Form {
            Section("Profil") {
                HStack {
                    Text("Prénom")
                    Spacer()
                    TextField("Prénom", text: $prenom)
                        .multilineTextAlignment(.trailing)
                }
                HStack {
                    Text("Nom")
                    Spacer()
                    TextField("Nom", text: $nom)
                        .multilineTextAlignment(.trailing)
                }
                HStack {
                    Text("Courriel")
                    Spacer()
                    Text(utilisateur.courriel)
                        .foregroundStyle(.secondary)
                }

                if !profilValide {
                    Text("Le prénom et le nom sont obligatoires.")
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            }

            Section {
                Button("Enregistrer") {
                    session.modifierProfil(id: utilisateur.id, prenom: prenom, nom: nom)
                    profilEnregistre = true
                }
                .disabled(!profilValide)

                if profilEnregistre {
                    Text("Profil enregistré.")
                        .foregroundStyle(.green)
                }
            }

            Section {
                Button("Changer le mot de passe") {
                    afficherMotDePasse = true
                }
            }
        }
        .navigationTitle("Profil")
        .sheet(isPresented: $afficherMotDePasse) {
            MotDePasseView(session: session, utilisateurID: utilisateur.id)
        }
    }

    private func estVide(_ texte: String) -> Bool {
        texte.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}

