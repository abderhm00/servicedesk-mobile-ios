import SwiftUI

struct LigneTicket: View {
    let ticket: Ticket

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: ticket.categorie.icone)
                .font(.title2)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 5) {
                Text(ticket.titre)
                    .font(.headline)

                HStack(spacing: 4) {
                    Text(ticket.categorie.libelle)
                    Text("·")
                    Text("Priorité :")
                    Text(ticket.priorite.libelle)
                }
                .foregroundStyle(.secondary)

                HStack(spacing: 4) {
                    Text(ticket.statut.libelle)
                    if !ticket.local.isEmpty {
                        Text("·")
                        Text("Local")
                        Text(ticket.local)
                    } else if !ticket.batiment.isEmpty {
                        Text("·")
                        Text(ticket.batiment)
                    }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
