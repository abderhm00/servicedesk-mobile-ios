import Foundation
import Observation

@Observable
class SessionViewModel {
    private let service = UtilisateursService()
    private var utilisateurs: [Utilisateur]
    var erreurSauvegarde = false

    init() {
        utilisateurs = service.charger()

        // Les comptes de l'ancien format sont réenregistrés tout de suite, sans mot de passe en clair.
        if utilisateurs.contains(where: { $0.provientAncienFormat }) {
            enregistrer()
        }
    }


    func utilisateur(avecId idTexte: String) -> Utilisateur? {
        guard let id = UUID(uuidString: idTexte) else {
            return nil
        }
        return utilisateurs.first { $0.id == id }
    }

    func courrielExiste(_ courriel: String) -> Bool {
        let recherche = nettoyer(courriel).lowercased()
        return utilisateurs.contains { $0.courriel.lowercased() == recherche }
    }

    func inscrire(prenom: String, nom: String, courriel: String, motDePasse: String) -> Utilisateur? {
        if courrielExiste(courriel) {
            return nil
        }
        let nouveau = Utilisateur(
            prenom: nettoyer(prenom),
            nom: nettoyer(nom),
            courriel: nettoyer(courriel),
            motDePasse: motDePasse
        )
        utilisateurs.append(nouveau)
        enregistrer()
        return nouveau
    }

    func connecter(courriel: String, motDePasse: String) -> Utilisateur? {
        let recherche = nettoyer(courriel).lowercased()
        guard let utilisateur = utilisateurs.first(where: { $0.courriel.lowercased() == recherche }),
              utilisateur.verifier(motDePasse: motDePasse) else {
            return nil
        }
        return utilisateur
    }

    func modifierProfil(id: UUID, prenom: String, nom: String) {
        if let index = utilisateurs.firstIndex(where: { $0.id == id }) {
            utilisateurs[index].prenom = nettoyer(prenom)
            utilisateurs[index].nom = nettoyer(nom)
            enregistrer()
        }
    }

    func changerMotDePasse(id: UUID, actuel: String, nouveau: String) -> Bool {
        if let index = utilisateurs.firstIndex(where: { $0.id == id }),
           utilisateurs[index].verifier(motDePasse: actuel) {
            utilisateurs[index].changerMotDePasse(nouveau)
            enregistrer()
            return true
        }
        return false
    }

    private func nettoyer(_ texte: String) -> String {
        texte.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func enregistrer() {
        erreurSauvegarde = !service.sauvegarder(utilisateurs)
    }
}
