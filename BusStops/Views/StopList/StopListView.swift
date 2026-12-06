//
//  StopListView.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import CoreLocation
import SwiftUI

struct StopListView: View {
    @Environment(LocationManager.self) private var locationManager

    @State private var stops: [Stop] = []
    @State private var error: Error?
    @State private var isLoading = false

    var body: some View {
        MapView(stops: stops)
            .sheet(isPresented: .constant(true)) {
                NavigationStack {
                    ListView(
                        stops: stops,
                        isLoading: isLoading
                    )
                }
                .presentationDetents([
                    .height(180), .medium, .large,
                ])
                .presentationBackgroundInteraction(
                    .enabled(upThrough: .medium)
                )
                .interactiveDismissDisabled()
            }
            .task(id: locationManager.location) {
                await loadStops()
            }
            .safeAreaInset(edge: .top) {
                if locationManager.isLocationOff {
                    ErrorBanner(
                        message:
                            "Location is off. Turn it on in Settings to see nearby stops."
                    )
                } else if error != nil {
                    ErrorBanner(message: "Couldn't load nearby stops.")
                }
            }
    }

    private func loadStops() async {
        guard let coordinate = locationManager.location?.coordinate else {
            return
        }
        isLoading = true
        defer { isLoading = false }
        do {
            stops = try await APIClient().nearbyBusStops(
                latitude: coordinate.latitude,
                longitude: coordinate.longitude,
            )
            error = nil
        } catch {
            self.error = error
            print(error)
        }
    }
}

#Preview {
    NavigationStack {
        StopListView()
            .environment(LocationManager.sample)
    }
}
