//
//  StopListView.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import SwiftUI

struct StopCard: View {
    let stop: Stop

    init(_ stop: Stop) {
        self.stop = stop
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            HStack(spacing: Spacing.small) {
                if let vehicleIcon = stop.attributes.vehicleIcon {
                    Image(systemName: vehicleIcon)
                        .font(.headline)
                }
                Text(stop.attributes.name)
                    .font(.headline)
                Spacer()
                if stop.attributes.wheelchairBoarding == 1 {
                    Image(systemName: "figure.roll")
                        .font(.subheadline)
                        .foregroundStyle(.blue)
                }
            }

            if let location = stop.attributes.locationText {
                Text(location)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }

    }
}

#Preview {
    StopCard(Stop.sample)
}
