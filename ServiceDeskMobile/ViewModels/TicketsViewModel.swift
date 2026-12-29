import Foundation
import Observation

@Observable
class TicketsViewModel {
    private let service = TicketsService()

    private let utilisateurID: UUID

    private var tousLesTickets: [Ticket]

    var erreurSauvegarde = false

    init(utilisateurID: UUID) {
        self.utilisateurID = utilisateurID
        tousLesTickets = service.charger()
    }

    var tickets: [Ticket] {
        tousLesTickets.filter { $0.proprietaireID == utilisateurID }
    }

    var nombreTotal: Int {
        tickets.count
    }

    func nombreTickets(statut: StatutTicket) -> Int {
        tickets.filter { $0.statut == statut }.count
    }

    func ticket(id: UUID) -> Ticket? {
        tickets.first { $0.id == id }
    }

    func rechercher(texte: String, filtre: FiltreStatut, tri: TriTickets) -> [Ticket] {
        let recherche = texte.trimmingCharacters(in: .whitespacesAndNewlines)

        let resultats = tickets.filter { ticket in
            let correspondTexte = recherche.isEmpty || ticket.titre.localizedStandardContains(recherche)
            let correspondStatut = filtre.statut == nil || ticket.statut == filtre.statut
            return correspondTexte && correspondStatut
        }

        return resultats.sorted { premier, deuxieme in
            switch tri {
            case .recents:
                return premier.dateCreation > deuxieme.dateCreation
            case .anciens:
                return premier.dateCreation < deuxieme.dateCreation
            case .prioriteCroissante:
                return premier.priorite < deuxieme.priorite
            case .prioriteDecroissante:
                return premier.priorite > deuxieme.priorite
            }
        }
    }

    func localisationValide(latitude: Double?, longitude: Double?, batiment: String, local: String) -> Bool {
        let aDesCoordonnees = latitude != nil && longitude != nil
        let aUnEmplacement = !batiment.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            || !local.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        return aDesCoordonnees || aUnEmplacement
    }

    func ajouter(titre: String, description: String, categorie: CategorieTicket, priorite: PrioriteTicket,
                 latitude: Double?, longitude: Double?, batiment: String, local: String) {
        let titreValide = titre.trimmingCharacters(in: .whitespacesAndNewlines)
        if titreValide.isEmpty { return }
        if !localisationValide(latitude: latitude, longitude: longitude, batiment: batiment, local: local) { return }

        let nouveau = Ticket(
            titre: titreValide,
            description: description,
            categorie: categorie,
            priorite: priorite,
            proprietaireID: utilisateurID,
            latitude: latitude,
            longitude: longitude,
            batiment: batiment.trimmingCharacters(in: .whitespacesAndNewlines),
            local: local.trimmingCharacters(in: .whitespacesAndNewlines)
        )
        tousLesTickets.append(nouveau)
        enregistrer()
    }

    func modifier(id: UUID, titre: String, description: String, categorie: CategorieTicket,
                  priorite: PrioriteTicket, statut: StatutTicket,
                  latitude: Double?, longitude: Double?, batiment: String, local: String) {
        let titreValide = titre.trimmingCharacters(in: .whitespacesAndNewlines)
        if titreValide.isEmpty { return }
        if !localisationValide(latitude: latitude, longitude: longitude, batiment: batiment, local: local) { return }

        if let index = indexDeMonTicket(id: id) {
            tousLesTickets[index].titre = titreValide
            tousLesTickets[index].description = description
            tousLesTickets[index].categorie = categorie
            tousLesTickets[index].priorite = priorite
            tousLesTickets[index].statut = statut
            tousLesTickets[index].latitude = latitude
            tousLesTickets[index].longitude = longitude
            tousLesTickets[index].batiment = batiment.trimmingCharacters(in: .whitespacesAndNewlines)
            tousLesTickets[index].local = local.trimmingCharacters(in: .whitespacesAndNewlines)
            enregistrer()
        }
    }

    func changerStatut(id: UUID, statut: StatutTicket) {
        if let index = indexDeMonTicket(id: id) {
            tousLesTickets[index].statut = statut
            enregistrer()
        }
    }

    func supprimer(id: UUID) {
        tousLesTickets.removeAll { $0.id == id && $0.proprietaireID == utilisateurID }
        enregistrer()
    }


    func reinitialiser() {
        tousLesTickets.removeAll { $0.proprietaireID == utilisateurID }
        tousLesTickets.append(contentsOf: DonneesDemo.tickets(proprietaireID: utilisateurID))
        enregistrer()
    }

    private func indexDeMonTicket(id: UUID) -> Int? {
        tousLesTickets.firstIndex { $0.id == id && $0.proprietaireID == utilisateurID }
    }

    private func enregistrer() {
        erreurSauvegarde = !service.sauvegarder(tousLesTickets)
    }
}
