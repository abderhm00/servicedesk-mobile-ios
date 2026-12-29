//
//  PrioriteTicket.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1
//

import SwiftUI

enum PrioriteTicket: Int, Codable, CaseIterable, Identifiable, Comparable {
    case basse = 0
    case moyenne = 1
    case haute = 2
    case critique = 3

    var id: Int { rawValue }

    var libelle: LocalizedStringKey {
        switch self {
        case .basse: return "Basse"
        case .moyenne: return "Moyenne"
        case .haute: return "Haute"
        case .critique: return "Critique"
        }
    }

    static func < (gauche: PrioriteTicket, droite: PrioriteTicket) -> Bool {
        gauche.rawValue < droite.rawValue
    }
}
