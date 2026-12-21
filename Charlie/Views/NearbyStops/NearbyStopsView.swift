import CoreLocation
import SwiftUI

struct NearbyStopsView: View {
    @Environment(LocationManager.self) private var locationManager

    @State private var stops: [Stop] = []
    /// Stop ids pushed onto the sheet's navigation stack. It holds at most one: the stop being shown
    @State private var path: [String] = []
    @State private var detent: PresentationDetent = .height(180)

    @State private var error: Error?
    @State private var isLoading = false

    var body: some View {
        StopMap(location: locationManager.location, stops: stops, selectedStopId: selectedStop)
            .sheet(isPresented: .constant(true)) {
                NavigationStack(path: $path) {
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
                    .navigationDestination(for: String.self) { stopId in
                        StopDetailView(stopId: stopId)
                    }
                }
                .presentationDetents(
                    [.height(180), .medium, .large],
                    selection: $detent
                )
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
            .safeAreaInset(edge: .top) {
                if error != nil {
                    ErrorBanner(message: "Couldn't load nearby stops.")
                }
            }
    }

    /// The map's selected pin is whichever stop the sheet is showing, so the two can't disagree:
    /// going back deselects the pin, and opening a stop from the list highlights it.
    private var selectedStop: Binding<String?> {
        Binding(
            get: { path.last },
            set: { id in
                // Ignore deselection (a tap on empty map) so the open stop stays open
                guard let id, path.last != id else { return }
                // Replace rather than stack, so Back always returns to the list
                path = [id]
                // At the smallest height the details would be hidden, so raise the sheet
                if detent == .height(180) {
                    detent = .medium
                }
            }
        )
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
