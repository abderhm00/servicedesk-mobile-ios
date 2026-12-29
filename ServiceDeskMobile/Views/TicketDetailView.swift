import SwiftUI

struct TicketDetailView: View {
    let tickets: TicketsViewModel
    let id: UUID

    @Environment(\.dismiss) private var dismiss
    @State private var afficherModification = false
    @State private var afficherSuppression = false
    @State private var afficherStatuts = false

    var body: some View {
        Form {
            if let ticket = tickets.ticket(id: id) {
                Section("Demande") {
                    Text(ticket.titre)
                        .font(.headline)
                    Text(ticket.description)
                }

                Section("Informations") {
                    HStack {
                        Text("Catégorie")
                        Spacer()
                        Text(ticket.categorie.libelle)
                    }
                    HStack {
                        Text("Priorité")
                        Spacer()
                        Text(ticket.priorite.libelle)
                    }
                    HStack {
                        Text("Statut")
                        Spacer()
                        Text(ticket.statut.libelle)
                    }
                    HStack {
                        Text("Date de création")
                        Spacer()
                        Text(ticket.dateCreation, format: .dateTime.day().month().year())
                    }
                }

                Section("Localisation") {
                    if let latitude = ticket.latitude, let longitude = ticket.longitude {
                        HStack {
                            Text("Latitude")
                            Spacer()
                            Text(String(format: "%.4f", latitude))
                        }
                        HStack {
                            Text("Longitude")
                            Spacer()
                            Text(String(format: "%.4f", longitude))
                        }
                    }
                    if !ticket.batiment.isEmpty {
                        HStack {
                            Text("Bâtiment / emplacement")
                            Spacer()
                            Text(ticket.batiment)
                        }
                    }
                    if !ticket.local.isEmpty {
                        HStack {
                            Text("Local / détail")
                            Spacer()
                            Text(ticket.local)
                        }
                    }
                }

                Section("Actions") {
                    Button("Changer le statut") {
                        afficherStatuts = true
                    }
                    Button("Modifier le ticket") {
                        afficherModification = true
                    }
                    Button("Supprimer le ticket", role: .destructive) {
                        afficherSuppression = true
                    }
                }
            } else {
                Text("Ce ticket n'existe plus.")
            }
        }
        .navigationTitle("Détail du ticket")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $afficherModification) {
            if let ticket = tickets.ticket(id: id) {
                TicketFormView(tickets: tickets, ticket: ticket)
            }
        }
        .confirmationDialog("Choisir un statut", isPresented: $afficherStatuts) {
            ForEach(StatutTicket.allCases) { statut in
                Button(statut.libelle) {
                    tickets.changerStatut(id: id, statut: statut)
                }
            }
        }
        .alert("Supprimer ce ticket ?", isPresented: $afficherSuppression) {
            Button("Supprimer", role: .destructive) {
                tickets.supprimer(id: id)
                dismiss()
            }
            Button("Annuler", role: .cancel) {
            }
        } message: {
            Text("Voulez-vous vraiment supprimer ce ticket ?")
        }
    }
}
