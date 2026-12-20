//
//  DetailView.swift
//  BusStops
//
//  Created by Yenny on 12/6/26.
//

import SwiftUI

struct StopDetailView: View {
    let stopId: String
    @State private var stop: Stop?

    @State private var error: Error?
    @State private var isLoading = false

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            if let stop {
                LabeledContent {
                    Text(stop.wheelchairBoarding.label)
                        .foregroundStyle(.secondary)
                } label: {
                    Label("Wheelchair Boarding", systemImage: "figure.roll")
                }
//                Section("Routes") {
                    // TODO routes
//                }
            } else if error == nil {
                ProgressView()
            }
        }
        .padding()
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .topLeading
        )
        .safeAreaInset(edge: .top) {
            if error != nil {
                ErrorBanner(message: "Couldn't load stop.")
            }
        }
        .navigationTitle(stop?.name ?? "")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await loadStop()
        }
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
