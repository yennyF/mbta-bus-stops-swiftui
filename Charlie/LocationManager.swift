import CoreLocation
import Observation

@Observable
final class LocationManager: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    var location: CLLocation?

    var authorizationStatus: CLAuthorizationStatus = .notDetermined
    var needsPermission: Bool {
        authorizationStatus == .notDetermined
    }

    override init() {
        super.init()
        manager.delegate = self
    }

    /// Shows the permission prompt
    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    /// fires when the user responds. As soon as they say yes, we ask for an actual location reading
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus

        let status = manager.authorizationStatus
        if status == .authorizedWhenInUse || status == .authorizedAlways {
            manager.requestLocation()
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        location = locations.last
    }

    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {
        print("Failed to get location: \(error.localizedDescription)")
    }
}

extension LocationManager {
    static var sample: LocationManager {
        LocationManager()
    }
    
    static let sampleLocation: CLLocation = CLLocation(
        latitude: 42.354567,
        longitude: -71.065249
    )
}
