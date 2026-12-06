//
//  APIClient.swift
//  BusStops
//
//  Created by Yenny on 12/4/26.
//

import SwiftUI

struct APIClient {
    let baseURL = URL(string: "https://api-v3.mbta.com")!
    var apiKey: String? = nil

    private let decoder: JSONDecoder = {
        let decoder = JSONDecoder()
        //        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }()

    func fetch<T: Decodable>(
        _ path: String,
        queryItems: [URLQueryItem] = [],
        as type: T.Type
    ) async throws -> T {
        var url = baseURL.appending(path: path)
        if !queryItems.isEmpty {
            url.append(queryItems: queryItems)
        }

        var request = URLRequest(url: url)
        if let apiKey {
            request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        }

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse,
            (200..<300).contains(http.statusCode)
        else {
            throw URLError(.badServerResponse)
        }
        return try decoder.decode(T.self, from: data)
    }

    func nearbyBusStops(
        latitude: Double,
        longitude: Double,
    ) async throws -> [Stop] {
        // MBTA's documented approximation: 0.02 degrees is approximately 1 mile
        let radius = 0.25 * 0.02  // miles to degrees
        
        let queryItems = [
            URLQueryItem(name: "filter[latitude]", value: String(latitude)),
            URLQueryItem(name: "filter[longitude]", value: String(longitude)),
            URLQueryItem(name: "filter[radius]", value: String(radius)),
            URLQueryItem(
                name: "filter[route_type]",
                value: String(VehicleType.bus.rawValue)
            ),
            URLQueryItem(name: "page[limit]", value: "50"),  // Could return thousands of stops, so limit to the closest 50
            URLQueryItem(name: "sort", value: "distance"),
            URLQueryItem(
                name: "fields[stop]",
                value: [
                    "name",
                    "wheelchair_boarding",
                    "vehicle_type",
                    "at_street",
                    "on_street",
                    "municipality",
                    "latitude",
                    "longitude",
                ].joined(separator: ",")
            ),
        ]

        let response = try await fetch(
            "/stops",
            queryItems: queryItems,
            as: StopsResponse.self
        )
        return response.data.map { $0.toModel() }
    }

    func stop(id: String) async throws -> Stop {
        try await fetch("/stops/\(id)", as: StopResponse.self).data.toModel()
    }
}
