//
//  StopList.swift
//  BusStops
//
//  Created by Yenny on 12/6/26.
//

import CoreLocation
import SwiftUI

struct StopList: View {
    @Environment(LocationManager.self) private var locationManager

    let stops: [Stop]
    let isLoading: Bool

    var body: some View {
        List {
            Section {
                // Show content once location is known and we're not on the initial load.
                // While refreshing, keep showing the previous stops instead of the skeleton.
                if let location = locationManager.location,
                    !isLoading || !stops.isEmpty
                {
                    if stops.isEmpty {
                        emptyView
                    } else {
                        ForEach(stops) { stop in
                            NavigationLink {
                                StopDetailView(stopId: stop.id)
                            } label: {
                                StopCard(stop: stop, location: location)
                            }
                        }
                    }
                } else {
                    skeletonView
                }
            }
        }
        .navigationTitle("Nearby bus stop")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var skeletonView: some View {
        ForEach(0..<5, id: \.self) { _ in
            StopCard(
                stop: .sample,
                location: CLLocation(
                    latitude: Stop.sample.latitude,
                    longitude: Stop.sample.longitude
                )
            )
        }
        .redacted(reason: .placeholder)
    }

    private var emptyView: some View {
        Text("No stops nearby")
            .foregroundStyle(.secondary)
    }
}

#Preview {
    NavigationStack {
        StopList(
            stops: [Stop.sample, Stop.sample, Stop.sample],
            isLoading: false
        )
        .environment(LocationManager.sample)
    }
}
