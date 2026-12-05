//
//  StopListView.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import SwiftUI

struct StopCard: View {
    let stop: Stop
    let distance: Double  // distance in miles
    var walkingTime: String? = nil
    let showVehicleType: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.medium) {
            HStack(spacing: Spacing.small) {
                if showVehicleType, let vehicleIcon = stop.vehicleIcon {
                    Image(systemName: vehicleIcon)
                        .font(.subheadline)
                }
                Text(stop.name)
                    .font(.headline)
            }

            HStack(spacing: Spacing.xSmall) {
                Text("\(distance, specifier: "%.2f") mi")

                if let walkingTime {
                    Text("·")
                    Text(walkingTime)
                }

                if stop.wheelchairBoarding == 1 {
                    Text("·")
                    Image(systemName: "figure.roll")
                        .font(.subheadline)
                        .foregroundStyle(.blue)
                }
            }

            if let location = stop.locationText {
                Text(location)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }

    }
}

#Preview {
    StopCard(stop: Stop.sample, distance: 2.2, walkingTime: "5 min")
}
