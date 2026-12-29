import SwiftUI

struct TicketsView: View {
    let tickets: TicketsViewModel
    @Binding var afficherCreation: Bool

    @State private var recherche = ""
    @State private var filtre: FiltreStatut = .tous
    @State private var tri: TriTickets = .recents
    @State private var mode: ModeAffichage = .liste
    @State private var selectionID: UUID? = nil
    @State private var ticketASupprimer: Ticket? = nil
    @State private var afficherSuppression = false

    var resultats: [Ticket] {
        tickets.rechercher(texte: recherche, filtre: filtre, tri: tri)
    }

    var ticketSelectionne: Ticket? {
        resultats.first { $0.id == selectionID }
    }

    var messageListeVide: LocalizedStringKey {
        tickets.nombreTotal == 0 ? "Aucun ticket enregistré." : "Aucun ticket ne correspond à la recherche."
    }

    var body: some View {
        List {
            Section {
                Picker("Affichage", selection: $mode) {
                    ForEach(ModeAffichage.allCases) { option in
                        Text(option.libelle)
                            .tag(option)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section("Recherche et filtres") {
                TextField("Rechercher un ticket", text: $recherche)
                    .submitLabel(.search)

                Picker("Statut", selection: $filtre) {
                    ForEach(FiltreStatut.allCases) { option in
                        Text(option.libelle)
                            .tag(option)
                    }
                }

                Picker("Trier par", selection: $tri) {
                    ForEach(TriTickets.allCases) { option in
                        Text(option.libelle)
                            .tag(option)
                    }
                }
            }

            if mode == .liste {
                Section("Tickets (\(resultats.count))") {
                    if resultats.isEmpty {
                        Text(messageListeVide)
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(resultats) { ticket in
                            NavigationLink(value: ticket) {
                                LigneTicket(ticket: ticket)
                            }
                        }
                        .onDelete { positions in
                            if let position = positions.first {
                                ticketASupprimer = resultats[position]
                                afficherSuppression = true
                            }
                        }
                    }
                }
            } else {
                Section("Carte") {
                    CarteTicketsView(tickets: resultats, selectionID: $selectionID)
                        .frame(height: 350)

                    if let ticket = ticketSelectionne {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(ticket.titre)
                                .font(.headline)
                            HStack {
                                Text("Priorité :")
                                Text(ticket.priorite.libelle)
                            }
                            HStack {
                                Text("Statut :")
                                Text(ticket.statut.libelle)
                            }
                            if !ticket.batiment.isEmpty {
                                HStack {
                                    Text("Bâtiment :")
                                    Text(ticket.batiment)
                                }
                            }
                            if !ticket.local.isEmpty {
                                HStack {
                                    Text("Local :")
                                    Text(ticket.local)
                                }
                            }
                        }
                        .font(.subheadline)

                        NavigationLink(value: ticket) {
                            Text("Voir le détail")
                        }
                    } else {
                        Text("Touchez un marqueur pour afficher la demande.")
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .navigationTitle("Tickets")
        .navigationDestination(for: Ticket.self) { ticket in
            TicketDetailView(tickets: tickets, id: ticket.id)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Ajouter") {
                    afficherCreation = true
                }
            }
        }
        .alert("Supprimer ce ticket ?", isPresented: $afficherSuppression) {
            Button("Supprimer", role: .destructive) {
                if let ticket = ticketASupprimer {
                    tickets.supprimer(id: ticket.id)
                }
            }
            Button("Annuler", role: .cancel) {
            }
        } message: {
            Text("Voulez-vous vraiment supprimer ce ticket ?")
        }
    }
}
