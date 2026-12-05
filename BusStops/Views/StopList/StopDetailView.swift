//
//  StopDetailView.swift
//  BusStops
//
//  Created by Yenny on 12/5/26.
//

import MapKit
import SwiftUI

struct StopDetailView: View {
    let stopId: String
    @State private var stop: Stop?

    @State private var error: Error?
    @State private var isLoading = false

    var body: some View {
        List {
            if let stop {
                Section("Location") {
                    detailLabel("Street", stop.locationText)
                    detailLabel("Address", stop.address)
                    detailLabel("City", stop.municipality)
                }
                Section("Accessibility", ) {
                    detailLabel(
                        "Wheelchair",
                        stop.wheelchairText,
                        icon: "figure.roll"
                    )
                }
                Section("Details") {
                    detailLabel("Description", stop.description)
                    detailLabel("Vehicle", stop.vehicleText)
                    detailLabel("Platform", stop.platformName)
                    //                row("Platform Code", stop.platformCode) // TODO map code
                    //                row("Location Type", stop.locationType) // TODO map code
                    detailLabel("Stop ID", stop.id)
                }
            } else {
                skeletonView
            }
        }
        .alert("Couldn't Load Stop", isPresented: .constant(error != nil)) {
            Button("Try Again") { Task { await loadStop() } }
            Button("Cancel", role: .cancel) { error = nil }
        } message: {
            Text(error?.localizedDescription ?? "")
        }
        .navigationTitle(stop?.name ?? "")
        .task {
            await loadStop()
        }
    }

    private func detailLabel(
        _ label: String,
        _ value: String?,
        icon: String? = nil
    )
        -> some View
    {
        Group {
            if let value, !value.isEmpty {
                LabeledContent {
                    Text(value)
                } label: {
                    if let icon {
                        Label {
                            Text(label)
                        } icon: {
                            Image(systemName: icon)
                                .font(.caption)
                        }
                    } else {
                        Text(label)
                    }
                }
            }
        }
    }

    private var skeletonView: some View {
        let sample = Stop.sample
        return Section("Location") {
            detailLabel("Street", sample.locationText)
            detailLabel("Address", sample.address)
            detailLabel("City", sample.municipality)
        }.redacted(reason: .placeholder)
    }

    private func loadStop() async {
        if stopId == Stop.sample.id {
            stop = Stop.sample  // preview: fake data, no network
        } else {
            do {
                isLoading = true
                defer { isLoading = false }
                stop = try await APIClient().stop(id: stopId)
                error = nil
            } catch {
                self.error = error
                print(error)
            }

        }
    }
}

#Preview {
    NavigationStack {
        StopDetailView(stopId: Stop.sample.id)
    }
}
