//
//  NearbyStopsView.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import CoreLocation
import SwiftUI

struct NearbyStopsView: View {
    @Environment(LocationManager.self) private var locationManager

    @State private var stops: [Stop] = []
    @State var selectedStopId: String?

    @State private var error: Error?
    @State private var isLoading = false

    var body: some View {
        StopMap(stops: stops, selectedStopId: $selectedStopId)
            .sheet(isPresented: .constant(true)) {
                NavigationStack {
                    StopList(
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
                .presentationBackground(.black) 
            }
            .task(id: locationManager.location) {
                await loadStops()
            }
            .onChange(of: selectedStopId) { _, id in
                // TODO change the navigation on the sheet
                // print("Selected stop:", id ?? "none")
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
        NearbyStopsView()
            .environment(LocationManager.sample)
    }
}
