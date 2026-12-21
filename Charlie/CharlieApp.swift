import SwiftUI

@main
struct CharlieApp: App {
    @State private var locationManager = LocationManager()

    var body: some Scene {
        WindowGroup {
            NearbyStopsView().environment(locationManager)
        }
    }
}
