//
//  Stop.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import CoreLocation
import Foundation

struct Stop: Identifiable {
    let id: String
    let parentStationID: String?
    let wheelchairBoarding: WheelchairBoarding
    let vehicleType: VehicleType?
    let platformName: String?
    let platformCode: String?
    let onStreet: String?
    let name: String
    let municipality: String?
    let longitude: Double
    let locationType: LocationType?
    let latitude: Double
    let description: String?
    let atStreet: String?
    let address: String?
}

extension Stop {
    static let sample = Stop(
        id: "000",
        parentStationID: nil,
        wheelchairBoarding: WheelchairBoarding.accessible,
        vehicleType: VehicleType.bus,
        platformName: "Red Line",
        platformCode: "5",
        onStreet: "Massachusetts Avenue",
        name: "Parker St @ Hagen Rd",
        municipality: "Cambridge",
        longitude: -71.065249,
//        longitude: -71.194994,
        locationType: LocationType.stop,
        latitude: 42.354567,
//        latitude: 42.316115,
        description: "Alewife - Red Line",
        atStreet: "Essex Street",
        address:
            "Alewife Brook Parkway and Cambridge Park Drive, Cambridge, MA 02140"
    )

    func formattedDistance(from location: CLLocation) -> String {
        let locationFrom = CLLocation(latitude: latitude, longitude: longitude)
        let meters = location.distance(from: locationFrom)
        let m = Measurement(value: meters, unit: UnitLength.meters)
        let miles = m.converted(to: .miles).value

        if miles < 0.1 {
            let feet = m.converted(to: .feet).value
            return "\(Int(feet)) ft"
        }
        return "\(miles.formatted(.number.precision(.fractionLength(1)))) mi"
    }
}

enum WheelchairBoarding: Int {
    case noInformation = 0
    case accessible = 1
    case inaccessible = 2

    var label: String {
        switch self {
        case .noInformation: "No information"
        case .accessible: "Accessible"
        case .inaccessible: "Inaccessible"
        }
    }
}

enum VehicleType: Int {
    case lightRail = 0
    case heavyRail = 1
    case commuterRail = 2
    case bus = 3
    case ferry = 4

    var label: String {
        switch self {
        case .lightRail: "Light rail"
        case .heavyRail: "Heavy Rail"
        case .commuterRail: "Commuter Rail"
        case .bus: "Bus"
        case .ferry: "Ferry"
        }
    }

    var icon: String {
        switch self {
        case .lightRail: "lightrail.fill"
        case .heavyRail: "tram.fill.tunnel"
        case .commuterRail: "train.side.front.car"
        case .bus: "bus.fill"
        case .ferry: "ferry.fill"
        }
    }
}

enum LocationType: Int {
    case stop = 0
    case station = 1
    case entrance = 2
    case genericNode = 3

    var label: String {
        switch self {
        case .stop: "Stop"
        case .station: "Station"
        case .entrance: "Entrance/Exit"
        case .genericNode: "Generic node"
        }
    }
}
