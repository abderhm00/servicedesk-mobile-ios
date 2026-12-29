import CoreLocation
import Observation

@Observable
class LocalisationService: NSObject {
    private let manager = CLLocationManager()

    var position: CLLocation?
    var statut: CLAuthorizationStatus = .notDetermined
    var messageErreur: String?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        statut = manager.authorizationStatus
    }

    func demanderPosition() {
        switch manager.authorizationStatus {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
        case .denied, .restricted:
            messageErreur = "Accès à la position refusé ou restreint."
        @unknown default:
            break
        }
    }
}

extension LocalisationService: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        statut = manager.authorizationStatus
        if statut == .authorizedWhenInUse || statut == .authorizedAlways {
            manager.requestLocation()
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        guard let derniere = locations.last,
              derniere.horizontalAccuracy >= 0 else {
            return
        }
        position = derniere
        messageErreur = nil
    }

    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {
        messageErreur = "Position indisponible : \(error.localizedDescription)"
    }
}
