//
//  StopListView.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import SwiftUI

struct StopListView: View {
    let client = APIClient()
    @State private var stops: [Stop] = []
    @State private var error: Error?

    var body: some View {
        List {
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
        .task {
            do {
                stops = try await client.fetch("/stops", as: StopsResponse.self)
                    .data
            } catch {
                self.error = error
            }
        }
    }
}

#Preview {
    StopListView()
}
