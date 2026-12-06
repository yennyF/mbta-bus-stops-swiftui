//
//  StopListView.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import CoreLocation
import SwiftUI

struct StopCard: View {
    let stop: Stop
    let showVehicleType: Bool = false
    let location: CLLocation

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            HStack(spacing: Spacing.medium) {
                if showVehicleType, let vehicleIcon = stop.vehicleType?.icon {
                    Image(systemName: vehicleIcon)
                        .font(.subheadline)
                }
                Text(stop.name)
                    .font(.headline)
            }

            HStack(spacing: Spacing.medium) {
                Text(stop.formattedDistance(from: location))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                if stop.wheelchairBoarding == WheelchairBoarding.accessible {
                    separator
                    Image(systemName: "figure.roll")
                        .font(.caption)
                        .foregroundStyle(.blue)
                }
            }
        }
    }

    private var separator: some View {
        Text("·")
            .foregroundStyle(.secondary)
    }
}

#Preview {
    StopCard(
        stop: Stop.sample,
        location: CLLocation(
            latitude: Stop.sample.latitude + 10,
            longitude: Stop.sample.longitude
        )
    )
}
