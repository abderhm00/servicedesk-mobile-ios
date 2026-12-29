import Foundation

struct UtilisateursService {
    private let store = JSONStore(nomFichier: "utilisateurs.json")

    func charger() -> [Utilisateur] {
        store.charger([Utilisateur].self) ?? []
    }

    @discardableResult
    func sauvegarder(_ utilisateurs: [Utilisateur]) -> Bool {
        store.sauvegarder(utilisateurs)
    }
}
