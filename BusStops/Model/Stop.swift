//
//  Stop.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import CoreLocation

struct Stop: Identifiable {
    let id: String
    let parentStationID: String?
    let wheelchairBoarding: Int?
    let vehicleType: Int?
    let platformName: String?
    let platformCode: String?
    let onStreet: String?
    let name: String
    let municipality: String?
    let longitude: Double
    let locationType: Int?
    let latitude: Double
    let description: String?
    let atStreet: String?
    let address: String?

    static let sample = Stop(
        id: "000",
        parentStationID: nil,
        wheelchairBoarding: 1,
        vehicleType: 3,
        platformName: "Red Line",
        platformCode: "5",
        onStreet: "Massachusetts Avenue",
        name: "Parker St @ Hagen Rd",
        municipality: "Cambridge",
        longitude: -71.194994,
        locationType: 0,
        latitude: 42.316115,
        description: "Alewife - Red Line",
        atStreet: "Essex Street",
        address:
            "Alewife Brook Parkway and Cambridge Park Drive, Cambridge, MA 02140"
    )
}

extension Stop {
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
        let on = onStreet?.isEmpty == false ? onStreet : nil
        let at = atStreet?.isEmpty == false ? atStreet : nil

        switch (on, at) {
        case (let on?, let at?): return "\(on) at \(at)"
        case (let on?, nil): return on
        default:
            return municipality?.isEmpty == false ? municipality : nil
        }
    }

    func distanceInMiles(from location: CLLocation) -> Double {
        let stopLocation = CLLocation(latitude: latitude, longitude: longitude)
        let meters = location.distance(from: stopLocation)
        return meters / 1609.344
    }

    func walkingTimeText(from location: CLLocation) -> String {
        let miles = distanceInMiles(from: location)
        let minutes = max(1, (miles * 20).rounded())  // about 3 mph, at least 1 minute
        let duration = Duration.seconds(minutes * 60)
        return duration.formatted(
            .units(allowed: [.hours, .minutes], width: .abbreviated)
        )
    }
}

struct StopDTO: Decodable {
    let id: String
    let relationships: Relationships?
    let attributes: Attributes

    struct RelationshipRef: Decodable {
        let data: ResourceID?
    }

    struct ResourceID: Decodable {
        let id: String
        let type: String
    }

    struct Attributes: Decodable {
        let name: String
        let description: String?
        let address: String?
        let on_street: String?
        let at_street: String?
        let municipality: String?
        let latitude: Double
        let longitude: Double
        let platform_name: String?
        let platform_code: String?
        let location_type: Int?
        let vehicle_type: Int?
        let wheelchair_boarding: Int?
    }

    struct Relationships: Decodable {
        let parent_station: RelationshipRef?
    }

    func toModel() -> Stop {
        let a = attributes
        return Stop(
            id: id,
            parentStationID: relationships?.parent_station?.data?.id,
            wheelchairBoarding: a.wheelchair_boarding,
            vehicleType: a.vehicle_type,
            platformName: a.platform_name,
            platformCode: a.platform_code,
            onStreet: a.on_street,
            name: a.name,
            municipality: a.municipality,
            longitude: a.longitude,
            locationType: a.location_type,
            latitude: a.latitude,
            description: a.description,
            atStreet: a.at_street,
            address: a.address,
        )
    }
}

struct StopsResponse: Decodable {
    let data: [StopDTO]
}

struct StopResponse: Decodable {
    let data: StopDTO
}
