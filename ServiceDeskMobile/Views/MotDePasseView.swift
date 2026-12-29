import SwiftUI

struct MotDePasseView: View {
    let session: SessionViewModel
    let utilisateurID: UUID

    @Environment(\.dismiss) private var dismiss

    @State private var actuel = ""
    @State private var nouveau = ""
    @State private var confirmation = ""
    @State private var actuelIncorrect = false

    var confirmationValide: Bool {
        !nouveau.isEmpty && nouveau == confirmation
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Mot de passe actuel") {
                    SecureField("Mot de passe actuel", text: $actuel)

                    if actuelIncorrect {
                        Text("Le mot de passe actuel est incorrect.")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                }

                Section("Nouveau mot de passe") {
                    SecureField("Nouveau mot de passe", text: $nouveau)
                    SecureField("Confirmation du mot de passe", text: $confirmation)

                    if !confirmation.isEmpty && nouveau != confirmation {
                        Text("Les mots de passe ne correspondent pas.")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Changer le mot de passe")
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
                    .disabled(actuel.isEmpty || !confirmationValide)
                }
            }
        }
    }

    private func enregistrer() {
        if session.changerMotDePasse(id: utilisateurID, actuel: actuel, nouveau: nouveau) {
            dismiss()
        } else {
            actuelIncorrect = true
        }
    }
}
