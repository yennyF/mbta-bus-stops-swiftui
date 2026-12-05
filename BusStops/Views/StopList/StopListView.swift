//
//  StopListView.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import CoreLocation
import SwiftUI

struct StopListView: View {
    private let client = APIClient()
    @State private var stops: [Stop] = []
    @State private var error: Error?
    @State private var locationManager: LocationManager

    init(locationManager: LocationManager = LocationManager()) {
        _locationManager = State(initialValue: locationManager)
    }

    var body: some View {
        List {
            Section("My location") {
                if let location = locationManager.location {
                    Text("You're here:")
                        .foregroundStyle(.secondary)
                    Text(
                        String(
                            format: "%.4f, %.4f",
                            location.coordinate.latitude,
                            location.coordinate.longitude
                        )
                    )
                    .font(.headline)
                } else {
                    Text("Finding your location…")
                        .foregroundStyle(.secondary)
                }
            }
            Section("Nearby stops") {
                if stops.isEmpty {
                    Text("No stops nearby")
                        .foregroundStyle(.secondary)
                }
                ForEach(stops) { stop in
                    StopCard(stop)
                }
            }
        }
        .overlay {
            if stops.isEmpty && error == nil { ProgressView() }
        }
        .task(id: locationManager.location) {
            guard let coordinate = locationManager.location?.coordinate else {
                return
            }
            do {
                let response = try await client.fetch(
                    "/stops",
                    queryItems: [
                        URLQueryItem(
                            name: "filter[latitude]",
                            value: "\(coordinate.latitude)"
                        ),
                        URLQueryItem(
                            name: "filter[longitude]",
                            value: "\(coordinate.longitude)"
                        ),
                        URLQueryItem(name: "filter[radius]", value: "0.01"),
                        URLQueryItem(name: "filter[route_type]", value: "3"),
                        URLQueryItem(name: "sort", value: "distance"),
                    ],
                    as: StopsResponse.self
                )

                //                var seen = Set<String>()
                //                var result: [Stop] = []
                //
                //                for dto in response.data {
                //                    let stop = dto.toModel()
                //                    let key = stop.parentStationID ?? stop.id
                //                    if seen.contains(key) { continue }
                //                    seen.insert(key)
                //                    result.append(stop)
                //                }
                //                stops = result
                stops = response.data.map { $0.toModel() }

            } catch {
                self.error = error
                print(error)
            }
        }
    }
}

#Preview {
    StopListView(
        locationManager: LocationManager(
            // Set a Boston location for testing            
            location: CLLocation(latitude: 42.354567, longitude: -71.065249)
        )
    )
}
