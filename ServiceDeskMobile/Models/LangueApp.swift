//
//  LangueApp.swift
//  LangueForceeSwiftUI
//
//  Khalil Loghlam
//

import Foundation

enum LangueApp: String, CaseIterable, Identifiable {
    case francais
    case anglais

    var id: String { rawValue }

    var titre: String {
        self == .francais ? "Français" : "English"
    }

    var localeIdentifier: String {
        self == .francais ? "fr_CA" : "en_CA"
    }
}
