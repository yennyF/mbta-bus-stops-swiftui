import CoreLocation
import MapKit
import SwiftUI

struct StopMap: View {
    var location: CLLocation?
    let stops: [Stop]
    @Binding var selectedStopId: String?

    @State private var position: MapCameraPosition = .automatic

    var body: some View {
        Map(
            position: $position,
            interactionModes: .all,
            selection: $selectedStopId
        ) {
            UserAnnotation()
            ForEach(stops) { stop in
                Marker(
                    stop.name,
                    systemImage: VehicleType.bus.icon,
                    coordinate: CLLocationCoordinate2D(
                        latitude: stop.latitude,
                        longitude: stop.longitude
                    )
                )
                // `Map(selection:)` only selects markers tagged with a value of the same type,
                // so tapping this pin sets `selectedStopId` to the stop's id
                .tag(stop.id)
            }
        }
        .mapControls {
            MapUserLocationButton()  // lets the user re-center on themselves
            MapCompass()
        }
        .onChange(of: location, initial: true) {
            guard let coordinate = location?.coordinate else {
                return
            }
            position = .region(
                MKCoordinateRegion(
                    center: coordinate,
                    span: MKCoordinateSpan(
                        latitudeDelta: 0.01,
                        longitudeDelta: 0.01
                    )
                )
            )
        }
    }
}

#Preview {
    NavigationStack {
        StopMap(
            location: LocationManager.sampleLocation,
            stops: [Stop.sample],
            selectedStopId: .constant(nil)
        )
    }
}
