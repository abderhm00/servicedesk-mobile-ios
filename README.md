# ServiceDesk Mobile

An iOS help-desk app built with **Swift** and **SwiftUI**: employees create IT support tickets, track their status and see them on a map. Bilingual (French / English).

Built for the iOS Programming course at Collège Ahuntsic (Montréal, fall 2026), on top of the course's starter code.

<!-- Screenshots: add 2 or 3 simulator captures here, e.g. ![Tickets](docs/screenshots/tickets.png) -->

## Features
- **Accounts:** sign up, sign in, sign out, profile editing, password change
- **Tickets:** create, view, search, sort, filter, and swipe to delete with confirmation
- **Per-user data:** each user only sees their own tickets
- **Location:** attach a GPS position or a manual location, and switch between **List** and **Map** views (MapKit)
- **Settings:** French / English at runtime and dark mode

## Security
- Passwords are **never stored in plain text**: each account keeps a **PBKDF2-HMAC-SHA256** hash (600,000 iterations, OWASP recommendation) with a random 16-byte salt.
- Password checks use a **constant-time comparison**.
- Accounts saved by older versions (plain-text passwords) are **migrated automatically** on first launch.
- Saved JSON files use iOS **complete file protection** (encrypted while the device is locked).

## Architecture (MVVM)
| Folder | Role |
|---|---|
| `Models` | Users, tickets, categories, priorities, statuses |
| `Views` | SwiftUI screens (tabs, forms, list, map, profile, settings) |
| `ViewModels` | State and actions (`@Observable`) |
| `Services` | JSON storage, users, tickets and localization |

- Data is saved locally in `utilisateurs.json` and `tickets.json` (Documents folder).
- `@AppStorage` keeps the language, dark mode and signed-in user.
- Strings live in `Localizable.xcstrings` (FR / EN).

## Tech stack
Swift 5 · SwiftUI · Observation · MapKit · CoreLocation · CommonCrypto · iOS 17+

## Run it
1. Open `ServiceDeskMobile.xcodeproj` in Xcode 15 or later.
2. Pick an iPhone simulator and press **Run** (⌘R).
3. To run on a real device, choose your own team in *Signing & Capabilities*.

## What I learned
- Structuring a SwiftUI app with MVVM and `@Observable`
- Saving data locally with `Codable` and handling format migrations
- Working with location and maps on iOS
- Storing credentials safely: salted hashing, constant-time checks, file protection

## Roadmap
- Store the session token in the Keychain
- Enforce a minimum password length
- Unit tests for password hashing and ticket filtering

---

*Version française : application iOS de centre d'assistance (billets de soutien TI) en Swift et SwiftUI, réalisée dans le cadre du cours de programmation iOS au Collège Ahuntsic.*
