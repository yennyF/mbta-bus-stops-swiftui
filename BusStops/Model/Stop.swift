//
//  Stop.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

struct Stop: Identifiable, Decodable {
    let id: String
    let attributes: StopAttributes

    static let sample = Stop(
        id: "000",
        attributes: .sample
    )
}

struct StopAttributes: Decodable {
    let name: String
    let description: String?
    let wheelchairBoarding: Int?
    let vehicleType: Int?
    let atStreet: String?
    let onStreet: String?
    let municipality: String?

    static let sample = StopAttributes(
        name: "Parker St @ Hagen Rd",
        description: nil,
        wheelchairBoarding: 1,
        vehicleType: 3,
        atStreet: nil,
        onStreet: "Massachusetts Avenue",
        municipality: nil
    )

    /// Display name for `wheelchairBoarding`, which uses GTFS `wheelchair_boarding` values. See https://gtfs.org/documentation/schedule/reference/
    var wheelchairText: String {
        switch wheelchairBoarding {
        case 1: "Accessible"
        case 2: "Not accessible"
        default: "No information"
        }
    }

    /// Display name for `vehicleType`, which uses GTFS `route_type` values. See https://gtfs.org/documentation/schedule/reference/
    var vehicleText: String? {
        switch vehicleType {
        case 0: return "Light rail"
        case 1: return "Subway"
        case 2: return "Rail"
        case 3: return "Bus"
        case 4: return "Ferry"
        case 5: return "Cable tram"
        case 6: return "Aerial lift"
        case 7: return "Funicular"
        case 11: return "Trolleybus"
        case 12: return "Monorail"
        default: return nil
        }
    }

    var vehicleIcon: String? {
        switch vehicleType {
        case 0: return "lightrail.fill"
        case 1: return "tram.fill.tunnel"
        case 2: return "train.side.front.car"
        case 3: return "bus.fill"
        case 4: return "ferry.fill"
        default: return nil
        }
    }

    var locationText: String? {
        if let on = onStreet, !on.isEmpty {
            return on
        }
        if let city = municipality, !city.isEmpty {
            return city
        }
        return nil
    }
}

struct StopsResponse: Decodable {
    let data: [Stop]
}
