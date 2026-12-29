//
//  StatutTicket.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1
//

import SwiftUI

enum StatutTicket: String, Codable, CaseIterable, Identifiable {
    case nouveau
    case enCours
    case resolu
    case ferme

    var id: String { rawValue }

    var libelle: LocalizedStringKey {
        switch self {
        case .nouveau: return "Nouveau"
        case .enCours: return "En cours"
        case .resolu: return "Résolu"
        case .ferme: return "Fermé"
        }
    }

    var libellePluriel: LocalizedStringKey {
        switch self {
        case .nouveau: return "Nouveaux"
        case .enCours: return "En cours"
        case .resolu: return "Résolus"
        case .ferme: return "Fermés"
        }
    }
}
