import SwiftUI

struct AccueilView: View {
    let tickets: TicketsViewModel
    let utilisateur: Utilisateur
    @Binding var ongletSelectionne: OngletPrincipal
    @Binding var afficherCreation: Bool

    let colonnes = [GridItem(.adaptive(minimum: 140))]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Bonjour \(utilisateur.prenom)")
                        .font(.largeTitle)
                        .bold()
                    Text("Suivi des demandes de support informatique")
                        .foregroundStyle(.secondary)
                }

                HStack {
                    Image(systemName: "ticket.fill")
                        .font(.largeTitle)
                    Spacer()
                    VStack(alignment: .trailing) {
                        Text("\(tickets.nombreTotal)")
                            .font(.largeTitle)
                            .bold()
                        Text("tickets au total")
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(.gray.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 12))

                Text("Par statut")
                    .font(.title2)
                    .bold()

                LazyVGrid(columns: colonnes, spacing: 12) {
                    ForEach(StatutTicket.allCases) { statut in
                        VStack(spacing: 8) {
                            Text("\(tickets.nombreTickets(statut: statut))")
                                .font(.largeTitle)
                                .bold()
                            Text(statut.libellePluriel)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.gray.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }

                Text("Accès rapide")
                    .font(.title2)
                    .bold()

                Button("Créer une demande") {
                    afficherCreation = true
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)

                Button("Voir tous les tickets") {
                    ongletSelectionne = .tickets
                }
                .buttonStyle(.bordered)
                .frame(maxWidth: .infinity)
            }
            .padding()
        }
        .navigationTitle("Accueil")
    }
}
