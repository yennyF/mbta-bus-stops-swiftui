import CoreLocation
import SwiftUI

struct NearbyStopsView: View {
    @Environment(LocationManager.self) private var locationManager

    @State private var stops: [Stop] = []
    @State var selectedStopId: String?

    @State private var error: Error?
    @State private var isLoading = false

    var body: some View {
        StopMap(location: locationManager.location, stops: stops, selectedStopId: $selectedStopId)
            .sheet(isPresented: .constant(true)) {
                NavigationStack {
                    Group {
                        if locationManager.isLocationOff {
                            List {
                                LocationOffView()
                            }
                        } else if locationManager.location == nil,
                            locationManager.locationError != nil
                        {
                            List {
                                locationErrorView
                            }
                        } else {
                            StopList(
                                location: locationManager.location,
                                stops: stops,
                                isLoading: isLoading
                            )
                            // A new location re-runs `.task(id:)` below, which reloads the stops
                            .refreshable {
                                await locationManager.refreshLocation()
                            }
                        }
                    }
                    .navigationTitle("Nearby bus stop")
                    .navigationBarTitleDisplayMode(.inline)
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
            .onAppear {
                locationManager.requestPermission()
            }
            .task(id: locationManager.location) {
                await loadStops()
            }
            .onChange(of: selectedStopId) { _, id in
                // TODO change the navigation on the sheet
                // print("Selected stop:", id ?? "none")
            }
            .safeAreaInset(edge: .top) {
                if error != nil {
                    ErrorBanner(message: "Couldn't load nearby stops.")
                }
            }
    }

    /// Location is allowed, but the first reading failed (e.g. no GPS signal), so there's nothing to load yet
    private var locationErrorView: some View {
        VStack(alignment: .leading, spacing: Spacing.medium) {
            Text("Couldn't find your location.")
                .foregroundStyle(.secondary)
            Button("Try Again") {
                locationManager.requestLocation()
            }
        }
    }

    private func loadStops() async {
        guard let coordinate = locationManager.location?.coordinate else {
            return
        }
        isLoading = true
        do {
            let nearbyStops = try await APIClient().nearbyBusStops(
                latitude: coordinate.latitude,
                longitude: coordinate.longitude
            )
            // A newer location replaced this load (`.task(id:)` cancelled it), so leave the
            // state to the newer load. Otherwise a stale result or a "cancelled" error could
            // overwrite it, or `isLoading = false` could end its skeleton early.
            guard !Task.isCancelled else { return }
            stops = nearbyStops
            error = nil
        } catch {
            guard !Task.isCancelled else { return }
            self.error = error
            print(error)
        }
        isLoading = false
    }
}

#Preview {
    NearbyStopsView()
        .environment(LocationManager.sample)
}
