//
//  LocationManager.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import CoreLocation
import Observation

@Observable
final class LocationManager: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    var location: CLLocation?

    var authorizationStatus: CLAuthorizationStatus = .notDetermined
    var isLocationOff: Bool {
        authorizationStatus == .denied || authorizationStatus == .restricted
    }

    init(location: CLLocation? = nil) {
        super.init()

        if let location {
            self.location = location  // fixed location: skip CoreLocation entirely
        } else {
            manager.delegate = self  // real location: ask for permission and position
        }
    }

    /// kicks off the permission prompt
    func requestLocation() {
        manager.requestWhenInUseAuthorization()
    }

    /// fires when the user responds. As soon as they say yes, we ask for an actual location reading
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus

        switch manager.authorizationStatus {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
        default:
            break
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
        LocationManager(
            location: CLLocation(latitude: 42.354567, longitude: -71.065249)
        )
    }
}
