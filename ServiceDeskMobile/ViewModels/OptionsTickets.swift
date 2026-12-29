import SwiftUI

enum FiltreStatut: String, CaseIterable, Identifiable {
    case tous
    case nouveau
    case enCours
    case resolu
    case ferme

    var id: String { rawValue }

    var libelle: LocalizedStringKey {
        switch self {
        case .tous: return "Tous"
        case .nouveau: return "Nouveau"
        case .enCours: return "En cours"
        case .resolu: return "Résolu"
        case .ferme: return "Fermé"
        }
    }

    var statut: StatutTicket? {
        switch self {
        case .tous: return nil
        case .nouveau: return .nouveau
        case .enCours: return .enCours
        case .resolu: return .resolu
        case .ferme: return .ferme
        }
    }
}

enum TriTickets: String, CaseIterable, Identifiable {
    case recents
    case anciens
    case prioriteCroissante
    case prioriteDecroissante

    var id: String { rawValue }

    var libelle: LocalizedStringKey {
        switch self {
        case .recents: return "Plus récents"
        case .anciens: return "Plus anciens"
        case .prioriteCroissante: return "Priorité croissante"
        case .prioriteDecroissante: return "Priorité décroissante"
        }
    }
}

enum ModeAffichage: String, CaseIterable, Identifiable {
    case liste
    case carte

    var id: String { rawValue }

    var libelle: LocalizedStringKey {
        switch self {
        case .liste: return "Liste"
        case .carte: return "Carte"
        }
    }
}
