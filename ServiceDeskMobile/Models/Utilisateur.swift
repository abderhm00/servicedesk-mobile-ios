import CommonCrypto
import Foundation
import Security

struct Utilisateur: Identifiable, Codable {
    let id: UUID
    var prenom: String
    var nom: String
    let courriel: String

    /// Empreinte du mot de passe : le mot de passe lui-même n'est jamais enregistré.
    private(set) var empreinte: EmpreinteMotDePasse

    /// Vrai si le compte vient de l'ancien format (mot de passe en clair) et doit être réenregistré.
    private(set) var provientAncienFormat = false

    init(
        id: UUID = UUID(),
        prenom: String,
        nom: String,
        courriel: String,
        motDePasse: String
    ) {
        self.id = id
        self.prenom = prenom
        self.nom = nom
        self.courriel = courriel
        self.empreinte = EmpreinteMotDePasse(motDePasse: motDePasse)
    }

    func verifier(motDePasse: String) -> Bool {
        empreinte.correspond(a: motDePasse)
    }

    mutating func changerMotDePasse(_ nouveau: String) {
        empreinte = EmpreinteMotDePasse(motDePasse: nouveau)
    }

    // MARK: - Codable (avec migration de l'ancien format)

    private enum CodingKeys: String, CodingKey {
        case id, prenom, nom, courriel, empreinte
        case motDePasse // ancien format, lu seulement pour la migration
    }

    init(from decoder: Decoder) throws {
        let conteneur = try decoder.container(keyedBy: CodingKeys.self)
        id = try conteneur.decode(UUID.self, forKey: .id)
        prenom = try conteneur.decode(String.self, forKey: .prenom)
        nom = try conteneur.decode(String.self, forKey: .nom)
        courriel = try conteneur.decode(String.self, forKey: .courriel)

        if let empreinte = try conteneur.decodeIfPresent(EmpreinteMotDePasse.self, forKey: .empreinte) {
            self.empreinte = empreinte
        } else {
            // Ancien fichier : le mot de passe était en clair. On le remplace par son empreinte.
            let ancienMotDePasse = try conteneur.decode(String.self, forKey: .motDePasse)
            self.empreinte = EmpreinteMotDePasse(motDePasse: ancienMotDePasse)
            self.provientAncienFormat = true
        }
    }

    func encode(to encoder: Encoder) throws {
        var conteneur = encoder.container(keyedBy: CodingKeys.self)
        try conteneur.encode(id, forKey: .id)
        try conteneur.encode(prenom, forKey: .prenom)
        try conteneur.encode(nom, forKey: .nom)
        try conteneur.encode(courriel, forKey: .courriel)
        try conteneur.encode(empreinte, forKey: .empreinte)
    }
}

/// Empreinte PBKDF2-HMAC-SHA256 d'un mot de passe, avec un sel aléatoire propre à chaque compte.
struct EmpreinteMotDePasse: Codable {
    let sel: Data
    let hachage: Data
    let iterations: Int

    /// Nombre d'itérations recommandé par l'OWASP pour PBKDF2-HMAC-SHA256.
    static let iterationsParDefaut = 600_000
    private static let tailleSel = 16
    private static let tailleHachage = 32

    init(motDePasse: String) {
        let sel = Self.selAleatoire()
        self.sel = sel
        self.iterations = Self.iterationsParDefaut
        self.hachage = Self.deriver(motDePasse, sel: sel, iterations: Self.iterationsParDefaut)
    }

    func correspond(a motDePasse: String) -> Bool {
        let candidat = Self.deriver(motDePasse, sel: sel, iterations: iterations)
        return Self.egaliteTempsConstant(candidat, hachage)
    }

    private static func selAleatoire() -> Data {
        var octets = [UInt8](repeating: 0, count: tailleSel)
        let statut = SecRandomCopyBytes(kSecRandomDefault, octets.count, &octets)
        precondition(statut == errSecSuccess, "Impossible de générer un sel aléatoire.")
        return Data(octets)
    }

    private static func deriver(_ motDePasse: String, sel: Data, iterations: Int) -> Data {
        var resultat = [UInt8](repeating: 0, count: tailleHachage)
        let octetsSel = [UInt8](sel)
        let longueurMotDePasse = motDePasse.utf8.count

        let statut = motDePasse.withCString { pointeurMotDePasse in
            CCKeyDerivationPBKDF(
                CCPBKDFAlgorithm(kCCPBKDF2),
                pointeurMotDePasse,
                longueurMotDePasse,
                octetsSel,
                octetsSel.count,
                CCPseudoRandomAlgorithm(kCCPRFHmacAlgSHA256),
                UInt32(iterations),
                &resultat,
                resultat.count
            )
        }
        precondition(Int(statut) == kCCSuccess, "Échec du calcul de l'empreinte du mot de passe.")
        return Data(resultat)
    }

    /// Compare deux empreintes sans s'arrêter au premier octet différent (contre les attaques temporelles).
    private static func egaliteTempsConstant(_ a: Data, _ b: Data) -> Bool {
        guard a.count == b.count else {
            return false
        }
        var difference: UInt8 = 0
        for (x, y) in zip(a, b) {
            difference |= x ^ y
        }
        return difference == 0
    }
}
