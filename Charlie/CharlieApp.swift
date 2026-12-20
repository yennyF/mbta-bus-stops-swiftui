import SwiftUI

@main
struct CharlieApp: App {
    @State private var locationManager = LocationManager()

    var body: some Scene {
        WindowGroup {
            WelcomeView().environment(locationManager)
        }
    }
}
