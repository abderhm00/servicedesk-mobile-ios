//
//  DonneesDemo.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1



import Foundation

enum DonneesDemo {
    static func tickets(proprietaireID: UUID) -> [Ticket] {
        [
            ticket("Problème Wi-Fi au 3e étage", "Le réseau sans fil se déconnecte toutes les 10 minutes dans la salle de réunion.",
                   .reseau, .haute, .enCours, joursPasses: 2,
                   proprietaireID: proprietaireID, local: "A-301", latitude: 45.5585, longitude: -73.6623),
            ticket("Installation de Microsoft Teams", "Besoin de Teams sur le portable pour les rencontres à distance.",
                   .logiciel, .basse, .resolu, joursPasses: 9,
                   proprietaireID: proprietaireID, local: "B-214", latitude: 45.5579, longitude: -73.6618),
            ticket("Impossible d'imprimer en couleur", "L'imprimante du 2e étage n'imprime qu'en noir et blanc.",
                   .imprimante, .moyenne, .ferme, joursPasses: 15,
                   proprietaireID: proprietaireID, local: "C-205"),
            ticket("Mot de passe expiré", "Le mot de passe a expiré et la session ne peut plus être ouverte.",
                   .compteUtilisateur, .haute, .resolu, joursPasses: 6,
                   proprietaireID: proprietaireID, local: "A-110", latitude: 45.5588, longitude: -73.6630),
            ticket("Serveur de fichiers inaccessible", "Le dossier partagé de la comptabilité ne répond plus.",
                   .reseau, .critique, .nouveau, joursPasses: 0.2,
                   proprietaireID: proprietaireID, local: "Salle des serveurs", latitude: 45.5582, longitude: -73.6611),
            ticket("Demande de formation sur Excel", "L'équipe de comptabilité souhaite une formation sur les tableaux croisés dynamiques.",
                   .autre, .basse, .enCours, joursPasses: 4,
                   proprietaireID: proprietaireID, local: "D-402"),
            ticket("VPN qui se déconnecte", "Le VPN se coupe après quelques minutes en télétravail.",
                   .reseau, .haute, .nouveau, joursPasses: 1,
                   proprietaireID: proprietaireID, local: "B-120", latitude: 45.5576, longitude: -73.6627),
            ticket("Licence Adobe expirée", "Acrobat indique que la licence est expirée.",
                   .logiciel, .moyenne, .enCours, joursPasses: 5,
                   proprietaireID: proprietaireID, local: "C-305", latitude: 45.5590, longitude: -73.6615),
            ticket("Clavier défectueux", "Plusieurs touches du clavier ne répondent plus.",
                   .materiel, .basse, .resolu, joursPasses: 12,
                   proprietaireID: proprietaireID, local: "A-012"),
            ticket("Accès refusé au dossier partagé", "Message « accès refusé » sur le dossier des ressources humaines.",
                   .compteUtilisateur, .haute, .enCours, joursPasses: 3,
                   proprietaireID: proprietaireID, local: "B-330", latitude: 45.5581, longitude: -73.6634),
            ticket("Bourrage papier récurrent", "L'imprimante du rez-de-chaussée se bloque à chaque impression recto verso.",
                   .imprimante, .basse, .ferme, joursPasses: 20,
                   proprietaireID: proprietaireID, local: "Rez-de-chaussée"),
            ticket("Application de paie qui plante", "L'application se ferme au moment de générer les talons de paie.",
                   .logiciel, .critique, .nouveau, joursPasses: 0.5,
                   proprietaireID: proprietaireID, local: "D-118", latitude: 45.5573, longitude: -73.6620)
        ]
    }

    private static func ticket(
        _ titre: String,
        _ description: String,
        _ categorie: CategorieTicket,
        _ priorite: PrioriteTicket,
        _ statut: StatutTicket,
        joursPasses: Double,
        proprietaireID: UUID,
        local: String,
        latitude: Double? = nil,
        longitude: Double? = nil
    ) -> Ticket {
        Ticket(
            titre: titre,
            description: description,
            categorie: categorie,
            priorite: priorite,
            statut: statut,
            dateCreation: Date(timeIntervalSinceNow: -joursPasses * 86_400),
            proprietaireID: proprietaireID,
            latitude: latitude,
            longitude: longitude,
            batiment: "Collège Ahuntsic",
            local: local
        )
    }
}
