import CoreLocation
import SwiftUI

struct StopList: View {
    let location: CLLocation?
    let stops: [Stop]
    let isLoading: Bool

    var body: some View {
        List {
            Section {
                // Show content once location is known and we're not on the initial load.
                // While refreshing, keep showing the previous stops instead of the skeleton.
                if let location, !isLoading || !stops.isEmpty {
                    if stops.isEmpty {
                        emptyView
                    } else {
                        ForEach(stops) { stop in
                            // Pushes the stop id; the parent's `.navigationDestination` shows its details
                            NavigationLink(value: stop.id) {
                                StopCard(stop: stop, location: location)
                            }
                        }
                    }
                } else {
                    skeletonView
                }
            }
        }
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
            location: LocationManager.sampleLocation,
            stops: [Stop.sample, Stop.sample, Stop.sample],
            isLoading: false
        )
        .navigationDestination(for: String.self) { stopId in
            StopDetailView(stopId: stopId)
        }
    }
}
