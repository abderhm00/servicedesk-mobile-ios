import Foundation

struct TicketsService {
    private let store = JSONStore(nomFichier: "tickets.json")


    func charger() -> [Ticket] {
        store.charger([Ticket].self) ?? []
    }

    @discardableResult
    func sauvegarder(_ tickets: [Ticket]) -> Bool {
        store.sauvegarder(tickets)
    }
}
