import SwiftUI

struct InscriptionView: View {
    let session: SessionViewModel

    @AppStorage("utilisateurConnecteID") private var utilisateurConnecteID = ""

    @State private var prenom = ""
    @State private var nom = ""
    @State private var courriel = ""
    @State private var motDePasse = ""
    @State private var confirmation = ""
    @State private var tentative = false


    var erreurPrenom: LocalizedStringKey? {
        if estVide(prenom) {
            return "Le prénom est obligatoire."
        }
        return nil
    }

    var erreurNom: LocalizedStringKey? {
        if estVide(nom) {
            return "Le nom est obligatoire."
        }
        return nil
    }

    var erreurCourriel: LocalizedStringKey? {
        if estVide(courriel) {
            return "Le courriel est obligatoire."
        }
        if !courriel.contains("@") || !courriel.contains(".") {
            return "Le courriel est invalide."
        }
        if session.courrielExiste(courriel) {
            return "Ce courriel est déjà utilisé."
        }
        return nil
    }

    var erreurMotDePasse: LocalizedStringKey? {
        if motDePasse.isEmpty {
            return "Le mot de passe est obligatoire."
        }
        return nil
    }

    var erreurConfirmation: LocalizedStringKey? {
        if confirmation.isEmpty {
            return "La confirmation est obligatoire."
        }
        if confirmation != motDePasse {
            return "Les mots de passe ne correspondent pas."
        }
        return nil
    }

    var formulaireValide: Bool {
        erreurPrenom == nil && erreurNom == nil && erreurCourriel == nil
            && erreurMotDePasse == nil && erreurConfirmation == nil
    }

    var body: some View {
        Form {
            Section("Identité") {
                TextField("Prénom", text: $prenom)
                afficher(erreurPrenom)
                TextField("Nom", text: $nom)
                afficher(erreurNom)
            }

            Section("Compte") {
                TextField("Courriel", text: $courriel)
                afficher(erreurCourriel)
                SecureField("Mot de passe", text: $motDePasse)
                afficher(erreurMotDePasse)
                SecureField("Confirmation du mot de passe", text: $confirmation)
                afficher(erreurConfirmation)
            }

            Section {
                Button("Créer le compte") {
                    creerCompte()
                }
            }
        }
        .navigationTitle("Créer un compte")
    }

    @ViewBuilder
    private func afficher(_ message: LocalizedStringKey?) -> some View {
        if tentative, let texte = message {
            Text(texte)
                .font(.caption)
                .foregroundStyle(.red)
        }
    }

    private func estVide(_ texte: String) -> Bool {
        texte.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func creerCompte() {
        tentative = true
        guard formulaireValide else {
            return
        }
        if let utilisateur = session.inscrire(prenom: prenom, nom: nom, courriel: courriel, motDePasse: motDePasse) {
            utilisateurConnecteID = utilisateur.id.uuidString
        }
    }
}
