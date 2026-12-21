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
        // Keyed on `stopId` because SwiftUI can reuse this view for a different stop
        // (e.g. tapping another map pin replaces the one shown), and a plain `.task`
        // only runs on first appear, so the old stop would stay on screen.
        .task(id: stopId) {
            await loadStop()
        }
    }

    private func loadStop() async {
        // Clear the previous stop so it isn't shown under the new title while loading
        stop = nil
        error = nil

        if stopId == Stop.sample.id {
            stop = Stop.sample  // preview: fake data, no network
        } else {
            do {
                isLoading = true
                defer { isLoading = false }
                let loadedStop = try await APIClient().stop(id: stopId)
                // A newer stopId cancelled this load, so let that load set the state
                guard !Task.isCancelled else { return }
                stop = loadedStop
            } catch {
                guard !Task.isCancelled else { return }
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
