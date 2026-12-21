import CoreLocation
import Observation

@Observable
final class LocationManager: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    var location: CLLocation?
    /// Set when the last location request failed. Cleared on the next request
    var locationError: Error?
    private var refreshContinuation: CheckedContinuation<Void, Never>?

    var authorizationStatus: CLAuthorizationStatus = .notDetermined
    var isLocationOff: Bool {
        authorizationStatus == .denied || authorizationStatus == .restricted
    }

    override init() {
        super.init()
        manager.delegate = self
    }

    /// Shows the permission prompt. Does nothing if the user has already answered it
    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    /// Asks for a single new location reading. The result arrives in `location` or `locationError`
    func requestLocation() {
        locationError = nil
        manager.requestLocation()
    }

    /// Like `requestLocation()`, but waits for the reading, so pull-to-refresh keeps spinning until it arrives
    func refreshLocation() async {
        await withCheckedContinuation { continuation in
            refreshContinuation?.resume()
            refreshContinuation = continuation
            requestLocation()
        }
    }

    /// fires when the user responds. As soon as they say yes, we ask for an actual location reading
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus

        let status = manager.authorizationStatus
        if status == .authorizedWhenInUse || status == .authorizedAlways {
            requestLocation()
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        location = locations.last
        finishRefresh()
    }

    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {
        print("Failed to get location: \(error.localizedDescription)")
        locationError = error
        finishRefresh()
    }

    private func finishRefresh() {
        refreshContinuation?.resume()
        refreshContinuation = nil
    }
}

extension LocationManager {
    static var sample: LocationManager {
        let manager = LocationManager()
        manager.location = sampleLocation
        return manager
    }
    
    static let sampleLocation: CLLocation = CLLocation(
        latitude: 42.354567,
        longitude: -71.065249
    )
}
