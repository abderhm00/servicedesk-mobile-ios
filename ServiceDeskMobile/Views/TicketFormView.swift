import CoreLocation
import SwiftUI

struct TicketFormView: View {
    let tickets: TicketsViewModel
    let ticketAModifier: Ticket?

    @Environment(\.dismiss) private var dismiss

    @State private var titre: String
    @State private var description: String
    @State private var categorie: CategorieTicket
    @State private var priorite: PrioriteTicket
    @State private var statut: StatutTicket

    @State private var batiment: String
    @State private var local: String
    @State private var localisation = LocalisationService()
    @State private var utiliserPositionActuelle: Bool

    let latitudeExistante: Double?
    let longitudeExistante: Double?

    init(tickets: TicketsViewModel, ticket: Ticket? = nil) {
        self.tickets = tickets
        self.ticketAModifier = ticket
        _titre = State(initialValue: ticket?.titre ?? "")
        _description = State(initialValue: ticket?.description ?? "")
        _categorie = State(initialValue: ticket?.categorie ?? .materiel)
        _priorite = State(initialValue: ticket?.priorite ?? .moyenne)
        _statut = State(initialValue: ticket?.statut ?? .nouveau)
        _batiment = State(initialValue: ticket?.batiment ?? "")
        _local = State(initialValue: ticket?.local ?? "")
        
        _utiliserPositionActuelle = State(initialValue: ticket == nil)
        latitudeExistante = ticket?.latitude
        longitudeExistante = ticket?.longitude
    }

    var titreValide: Bool {
        !titre.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var latitudeFinale: Double? {
        if utiliserPositionActuelle, let position = localisation.position {
            return position.coordinate.latitude
        }
        return latitudeExistante
    }

    var longitudeFinale: Double? {
        if utiliserPositionActuelle, let position = localisation.position {
            return position.coordinate.longitude
        }
        return longitudeExistante
    }

    var localisationValide: Bool {
        tickets.localisationValide(
            latitude: latitudeFinale,
            longitude: longitudeFinale,
            batiment: batiment,
            local: local
        )
    }

    var titreEcran: LocalizedStringKey {
        ticketAModifier == nil ? "Nouveau ticket" : "Modifier le ticket"
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Demande") {
                    TextField("Titre", text: $titre)

                    VStack(alignment: .leading) {
                        Text("Description")
                        TextEditor(text: $description)
                            .frame(minHeight: 110)
                    }
                }

                Section("Classification") {
                    Picker("Catégorie", selection: $categorie) {
                        ForEach(CategorieTicket.allCases) { option in
                            Text(option.libelle)
                                .tag(option)
                        }
                    }

                    Picker("Priorité", selection: $priorite) {
                        ForEach(PrioriteTicket.allCases) { option in
                            Text(option.libelle)
                                .tag(option)
                        }
                    }

                    if ticketAModifier != nil {
                        Picker("Statut", selection: $statut) {
                            ForEach(StatutTicket.allCases) { option in
                                Text(option.libelle)
                                    .tag(option)
                            }
                        }
                    }
                }

            
                Section("Localisation") {
                    TextField("Bâtiment / emplacement", text: $batiment)
                    TextField("Local / détail", text: $local)

                    if let latitude = latitudeFinale, let longitude = longitudeFinale {
                        Text("Latitude : \(String(format: "%.4f", latitude)) · Longitude : \(String(format: "%.4f", longitude))")
                            .font(.subheadline)
                    } else {
                        Text("Aucune position enregistrée.")
                            .foregroundStyle(.secondary)
                    }

                    Button("Utiliser ma position actuelle") {
                        utiliserPositionActuelle = true
                        localisation.demanderPosition()
                    }

                    if localisation.statut == .denied || localisation.statut == .restricted {
                        Text("Localisation refusée : saisissez le bâtiment ou le local.")
                            .foregroundStyle(.red)
                    } else if localisation.messageErreur != nil {
                        Text("Position indisponible : saisissez le bâtiment ou le local.")
                            .foregroundStyle(.red)
                    }

                    if !localisationValide {
                        Text("Une position ou un emplacement (bâtiment ou local) est obligatoire.")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle(titreEcran)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Enregistrer") {
                        enregistrer()
                    }
                    .disabled(!titreValide || !localisationValide)
                }
            }
            .onAppear {
        
                if ticketAModifier == nil {
                    localisation.demanderPosition()
                }
            }
        }
    }

    private func enregistrer() {
        if let ticket = ticketAModifier {
            tickets.modifier(
                id: ticket.id,
                titre: titre,
                description: description,
                categorie: categorie,
                priorite: priorite,
                statut: statut,
                latitude: latitudeFinale,
                longitude: longitudeFinale,
                batiment: batiment,
                local: local
            )
        } else {
            tickets.ajouter(
                titre: titre,
                description: description,
                categorie: categorie,
                priorite: priorite,
                latitude: latitudeFinale,
                longitude: longitudeFinale,
                batiment: batiment,
                local: local
            )
        }
        dismiss()
    }
}
