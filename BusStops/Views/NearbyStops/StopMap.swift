//
//  StopMap.swift
//  BusStops
//
//  Created by Yenny on 12/6/26.
//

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
            }
        }
        .mapControls {
            MapUserLocationButton()  // lets the user re-center on themselves
            MapCompass()
        }
        .onAppear {
            // Center on the user once, when the map first appears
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
