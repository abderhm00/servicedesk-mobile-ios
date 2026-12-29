# ServiceDesk Mobile V2

Projet iOS en Swift et SwiftUI (iOS 17).

## Organisation
- **Models** : les données des utilisateurs et des tickets.
- **Views** : les écrans.
- **ViewModels** : les données affichées et les actions.
- **Services** : la sauvegarde JSON et la localisation.

## Sauvegarde
Les comptes sont enregistrés dans `utilisateurs.json` et les demandes dans `tickets.json`.
`@AppStorage` conserve la langue, le mode sombre et l'identifiant de l'utilisateur connecté.
Les textes français et anglais sont dans `Localizable.xcstrings`.

## Fonctionnalités
Inscription, connexion, déconnexion, profil, changement de mot de passe, demandes par utilisateur, GPS ou emplacement manuel, affichage Liste/Carte, recherche, tri, filtrage et suppression par balayage avec confirmation.

## Vérification avant remise
La compilation et les tests complets dans Xcode restent à confirmer. Indiquer ici toute fonctionnalité non réalisée, s'il y en a, après ces tests.

## Ouverture
Ouvrir `ServiceDeskMobile.xcodeproj` dans Xcode et lancer l'application sur un simulateur iPhone.
