//
//  StopListView.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import CoreLocation
import SwiftUI

private enum LoadingStatus {
    case idle, initialLoading, reloading
}

private struct FetchKey: Equatable {
    let location: CLLocation?
    let radius: Double
}

struct StopListView: View {
    @Environment(LocationManager.self) private var locationManager

    @State private var stops: [Stop] = []
    private var visibleStops: [Stop] {
        wheelchairOnly ? stops.filter { $0.wheelchairBoarding == 1 } : stops
    }

    @State private var error: Error?
    @State private var isLoading = false
    private var loadingStatus: LoadingStatus {
        if !isLoading { return .idle }
        return stops.isEmpty ? .initialLoading : .reloading
    }

    @State private var showFilters = false
    @State private var radiusMiles: Double = 10.0  // Must match one of the picker's tags
    @State private var wheelchairOnly = false

    var body: some View {

        List {
            if locationManager.isLocationOff {
                locationOffView
            } else if let location = locationManager.location,
                loadingStatus != .initialLoading
            {
                Section {
                    if visibleStops.isEmpty {
                        emptyView
                    } else {
                        ForEach(visibleStops) { stop in
                            NavigationLink {
                                StopDetailView(stopId: stop.id)
                            } label: {
                                StopCard(
                                    stop: stop,
                                    distance: stop.distanceInMiles(
                                        from: location
                                    ),
                                    walkingTime: stop.walkingTimeText(
                                        from: location
                                    )
                                )
                            }
                        }
                    }
                }
            } else {
                Section { skeletonView }
            }
        }
        .alert("Couldn't Load Stops", isPresented: .constant(error != nil)) {
            Button("Try Again") { Task { await loadStops() } }
            Button("Cancel", role: .cancel) { error = nil }
        } message: {
            Text(error?.localizedDescription ?? "")
        }
        .overlay {
            if loadingStatus == .reloading { ProgressView() }
        }
        .refreshable {
            guard !isLoading else { return }
            await loadStops()
        }
        .navigationTitle("Nearby Bus Stops")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showFilters = true
                } label: {
                    Image(systemName: "slider.horizontal.3")
                }
                .accessibilityLabel("Filters")
            }
        }
        .sheet(isPresented: $showFilters) {
            NavigationStack {
                Form {
                    StopFilters(
                        radiusMiles: $radiusMiles,
                        wheelchairOnly: $wheelchairOnly
                    )
                }
                .navigationTitle("Filters")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Done") { showFilters = false }
                    }
                }
            }
            .presentationDetents([.medium])
        }
        .task(
            id: FetchKey(
                location: locationManager.location,
                radius: radiusMiles,
            )
        ) {
            await loadStops()
        }
    }

    private var skeletonView: some View {
        ForEach(0..<5, id: \.self) { _ in
            StopCard(stop: .sample, distance: 0.3)
        }
        .redacted(reason: .placeholder)
    }

    private var emptyView: some View {
        Text("No stops nearby")
            .foregroundStyle(.secondary)
    }

    private var locationOffView: some View {
        Text(
            "Location is off. Turn it on in Settings to see nearby stops."
        )
        .foregroundStyle(.secondary)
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
                radius: radiusMiles * 0.02  // radius miles to degrees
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
