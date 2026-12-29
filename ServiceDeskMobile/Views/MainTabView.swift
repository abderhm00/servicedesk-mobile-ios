import SwiftUI

enum OngletPrincipal: Hashable {
    case accueil
    case tickets
    case parametres
}

struct MainTabView: View {
    let utilisateur: Utilisateur
    let session: SessionViewModel

    @State private var tickets: TicketsViewModel
    @State private var ongletSelectionne: OngletPrincipal = .accueil
    @State private var afficherCreation = false

    init(utilisateur: Utilisateur, session: SessionViewModel) {
        self.utilisateur = utilisateur
        self.session = session
    
        _tickets = State(initialValue: TicketsViewModel(utilisateurID: utilisateur.id))
    }

    var body: some View {
        TabView(selection: $ongletSelectionne) {
            NavigationStack {
                AccueilView(
                    tickets: tickets,
                    utilisateur: utilisateur,
                    ongletSelectionne: $ongletSelectionne,
                    afficherCreation: $afficherCreation
                )
            }
            .tabItem {
                Label("Accueil", systemImage: "house")
            }
            .tag(OngletPrincipal.accueil)

            NavigationStack {
                TicketsView(tickets: tickets, afficherCreation: $afficherCreation)
            }
            .tabItem {
                Label("Tickets", systemImage: "ticket")
            }
            .tag(OngletPrincipal.tickets)

            NavigationStack {
                ParametresView(tickets: tickets, session: session, utilisateur: utilisateur)
            }
            .tabItem {
                Label("Paramètres", systemImage: "gearshape")
            }
            .tag(OngletPrincipal.parametres)
        }
        .sheet(isPresented: $afficherCreation) {
            TicketFormView(tickets: tickets)
        }
    }
}
