# Charlie

Find MBTA bus stops near you in Boston. Charlie shows the closest stops on a map and in a list sorted by distance, using data from the [MBTA V3 API](https://api-v3.mbta.com).

<div align="center">
    <img src="Screenshots/nearby_stops.png" width="200">
    <img src="Screenshots/stop_list.png" width="200">
    <img src="Screenshots/stop_detail.png" width="200">
</div>

## Features

- Nearby bus stops within about a quarter mile, on a map and in a list sorted by distance
- Distance to each stop and wheelchair accessibility at a glance
- Tap a stop in the list or a pin on the map to see its details
- Pull down on the list to refresh with your current location
- Clear messages when location is off or can't be found, with a shortcut to Settings

## Built with

SwiftUI, MapKit, Core Location and the MBTA V3 API. No third-party dependencies.

## Getting started

Requirements: Xcode 26.5 or later, iOS 26.5 or later.

1. Clone the repository and open `Charlie.xcodeproj`.
2. Choose an iPhone simulator or your device, then run (⌘R).
3. Allow location access when asked. In the simulator, pick a Boston location under **Features → Location → Custom Location** (for example, latitude `42.3555`, longitude `-71.0602`).

No API key is needed. Without one, the MBTA API allows about 20 requests per minute, which is plenty for personal use.

## Roadmap

- Routes and upcoming departures for each stop

## Disclaimer

Charlie is a personal project and isn't affiliated with or endorsed by the MBTA. Transit data is provided by the [MBTA](https://www.mbta.com/developers).
