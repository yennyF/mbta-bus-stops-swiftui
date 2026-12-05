//
//  BusStopsApp.swift
//  BusStops
//
//  Created by Yenny on 12/3/26.
//

import SwiftUI

@main
struct BusStopsApp: App {
    @State private var locationManager = LocationManager()

    var body: some Scene {
        WindowGroup {
            WelcomeView().environment(locationManager)
        }
    }
}
