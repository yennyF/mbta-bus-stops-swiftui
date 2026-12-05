//
//  StopListView.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import SwiftUI

struct StopFilters: View {
    @Binding var radiusMiles: Double
    @Binding var wheelchairOnly: Bool

    var body: some View {
        Section("Filters") {
            Picker("Walking distance", selection: $radiusMiles) {
                Text("Any").tag(10.0)  // about 0.2 degrees
                Text("0.25 mi").tag(0.25)
                Text("0.5 mi").tag(0.5)
                Text("1 mi").tag(1.0)
            }
            //                .pickerStyle(.segmented)
            Toggle("Wheelchair accessible only", isOn: $wheelchairOnly)
        }
    }
}
