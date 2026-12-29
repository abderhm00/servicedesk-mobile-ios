import Foundation

struct Ticket: Identifiable, Codable, Hashable {
    let id: UUID
    var titre: String
    var description: String
    var categorie: CategorieTicket
    var priorite: PrioriteTicket
    var statut: StatutTicket
    let dateCreation: Date
    let proprietaireID: UUID
    var latitude: Double?
    var longitude: Double?
    var batiment: String
    var local: String

    init(
        id: UUID = UUID(),
        titre: String,
        description: String,
        categorie: CategorieTicket,
        priorite: PrioriteTicket,
        statut: StatutTicket = .nouveau,
        dateCreation: Date = Date(),
        proprietaireID: UUID,
        latitude: Double? = nil,
        longitude: Double? = nil,
        batiment: String = "",
        local: String = ""
    ) {
        self.id = id
        self.titre = titre
        self.description = description
        self.categorie = categorie
        self.priorite = priorite
        self.statut = statut
        self.dateCreation = dateCreation
        self.proprietaireID = proprietaireID
        self.latitude = latitude
        self.longitude = longitude
        self.batiment = batiment
        self.local = local
    }
}
