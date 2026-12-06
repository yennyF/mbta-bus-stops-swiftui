//
//  StopDTO.swift
//  BusStops
//
//  Created by Yenny on 12/5/26.
//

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
        let wheelchair_boarding: Int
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
    }

    struct Relationships: Decodable {
        let parent_station: RelationshipRef?
    }
}

extension StopDTO {
    func toModel() -> Stop {
        let a = attributes
        return Stop(
            id: id,
            parentStationID: relationships?.parent_station?.data?.id,
            wheelchairBoarding: WheelchairBoarding(rawValue: a.wheelchair_boarding) ?? .noInformation,
            vehicleType: a.vehicle_type.flatMap { VehicleType(rawValue: $0) },
            platformName: a.platform_name,
            platformCode: a.platform_code,
            onStreet: a.on_street,
            name: a.name,
            municipality: a.municipality,
            longitude: a.longitude,
            locationType: a.location_type.flatMap { LocationType(rawValue: $0) },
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
