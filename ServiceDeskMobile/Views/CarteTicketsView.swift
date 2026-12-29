import MapKit
import SwiftUI

struct CarteTicketsView: View {
    let tickets: [Ticket]
    @Binding var selectionID: UUID?

    var ticketsSurCarte: [Ticket] {
        tickets.filter { $0.latitude != nil && $0.longitude != nil }
    }

    var body: some View {
        Map(selection: $selectionID) {
            ForEach(ticketsSurCarte) { ticket in
                Marker(
                    ticket.titre,
                    coordinate: CLLocationCoordinate2D(
                        latitude: ticket.latitude ?? 0,
                        longitude: ticket.longitude ?? 0
                    )
                )
                .tag(ticket.id)
            }
        }
    }
}
