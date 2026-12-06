//
//  RouteDTO.swift
//  BusStops
//
//  Created by Yenny on 12/6/26.
//

struct RouteDTO: Decodable {
    let id: String
    let attributes: Attributes
    
    struct Attributes: Decodable {
        let text_color: String?
        let short_name: String?
        let long_name: String?
        let color: String?
    }
}

extension RouteDTO {
    func toModel() -> Route {
        let a = attributes
        return Route(
            id: id,
            textColor: a.text_color,
            shortName: a.short_name,
            longName: a.long_name,
            color: a.color,
        )
    }
}
