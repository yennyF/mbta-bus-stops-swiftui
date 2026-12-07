# Stop Bus

<br />
   
This iOS app lists nearby bus stops. It is built with SwiftUI, MapKit, Core Location and using the [MBTA API](https://api-v3.mbta.com/docs/swagger/index.html#/Route/ApiWeb_RouteController_index)


## Part 1: Welcome view

<div align="center">
    <p align="row">
        <img src="Screenshots/landing_view.png" width="200">
    </p>
</div>


[Demo video at Screenshots/demo.mp4](Screenshots/demo.mp4)

### 📝 Requirements

Some conlusions from the reference video:

- The background slides until the black and white halves meet in the middle, and each piece of text animate with its own half
- While it slides, "busS" and "TOPS" animate separately, also "Listing Bus" and "Stops Near You".
- The text is not centered horizontally. This may be intentional, so the color change happens between two letters instead of in the middle of one.

### 💡 Approach

The animation resembles a masking technique. I had two options: use a mask, or split the text and animate each part with its own values to match the video as closely as possible.

Normally I would check with the team before going ahead, but for this assignment I had to decide on my own. It was a risky decision, because the requirements asked to match the video as closely as possible, and splitting the text might have gotten closer. I still chose the mask because:

- The color change always lines up with the background, so I don't need to keep separate animations or positions in sync.
- It's easier to change. To change the timing or the content, I only adjust the mask.
- It keeps the font's natural letter spacing. If I split the text, I would have to adjust the spacing by hand to make it look "right".

### 🧑‍🍳 Implementation

I placed two layers on top of each other and added a mask to the top one. As the mask slides, it reveals the layer underneath. I also added animations and delays to the text without splitting it. 

[BusStops/Views/Welcome](https://github.com/yennyF/BusStops/tree/182695747c373159e8689113a5fb1e9cd70bfcb8/BusStops/Views/Welcome)
````bash
BusStops/Views/Welcome
- SplashLayer.swift # one layer of the splash; used twice with swapped colors
- WelcomeViewView.swift # stacks the two layers and animates the mask
- ...
````

NOTE: As a small hack, I added left padding to the text by hand so the color split doesn't fall in the middle of a letter. This makes it look closer to the video. [/Views/Welcome/SplashLayer.swift](https://github.com/yennyF/BusStops/blob/182695747c373159e8689113a5fb1e9cd70bfcb8/BusStops/Views/Welcome/SplashLayer.swift#L24)

*Left: centered logo, the split cuts a letter. Right: with padding, the split falls between letter gaps.*

<div align="center">
    <p align="row">
      <img src="Screenshots/logo_center.png" width="280"> 
      <img src="Screenshots/logo_no_center.png" width="300">
    </p>
</div>

#### Small detours along the way

At first, I styled the Enter button by hand. Then I noticed the background was blurred, not just transparent, and realized it was Apple's built-in Liquid Glass style! Switching to it saved me from reinventing it.

## Part 2: Nearby bus stop

<div align="center">
    <p align="row">
        <img src="Screenshots/nearby_stops.png" width="200">
        <img src="Screenshots/stop_list.png" width="200">
        <img src="Screenshots/stop_detail.png" width="200">
    </p>
</div>

### 📝 Requirements

- [MBTA API](https://api-v3.mbta.com/docs/swagger/index.html#/Route/ApiWeb_RouteController_index)
- [CoreLocation](https://developer.apple.com/documentation/CoreLocation)
- Open ended desing

### 💡 Approach

Questions to consider for the assignment:

- What features are implicitly needed? 
  - List only nearby bus stops, sorted by distance. There is no need to list every stop, since stops far from the user aren't useful.
  - Get the user current location.

- What may be nice to have?
  - Show the bus stop in a map and the current location.
  - Tapping a stop on the map or on the list to see more details.
  - The routes and departures for each stop.

- What would be out of scope?
  - Searching for stops in any location.
  - Features like directions, sharing, or saving favorites.  

- What should not be included?
  - List stops for other vechicles, like subway.


I used built-in styles and Google Maps' bus stop search as a reference, which saved me time on design decisions. 

<div align="center">
    <img src="Screenshots/google_map.PNG" width="200">
</div>

### 🧑‍🍳 Implementation

The project is organized into three main layers: the API layer handles requests to the MBTA API, the models define the data, and the views display it.

````bash
BusStops/
- API
- Model
- Views
- ...
````

After reading the API documentation, I started implementing the model, then the API requests, then a simple view to check the data. Once that works, I go back to improve and optimize each part as many times as needed.

I began with the list view, since it covers the requirement. Once it was working, I added the map view, since MapKit made it simple.

#### Data model 
[BusStops/Model](https://github.com/yennyF/BusStops/tree/182695747c373159e8689113a5fb1e9cd70bfcb8/BusStops/Model) contains the definition of the data needed. StopDTO, which matches the API response, and Stop, which holds the data the views need.

Some values, like `wheelchairBoarding` or `vehicleType`, were created as `enum`. The API returns them as plain numbers, so the enums give them clear names and make the code safer and easier to read.

````bash
BusStops/Model/
- Stop.swift # holds what the app needs
- StopDTO.swift # matches the API response and converts it into Stop
- ...
````

#### API
[BusStops/API](https://github.com/yennyF/BusStops/tree/182695747c373159e8689113a5fb1e9cd70bfcb8/BusStops/API) handle the logic to fetch to the server. 

The request uses query parameters to get only what the app needs: `filter[latitude]`, `filter[longitude]`, and `filter[radius]` to find nearby stops, `filter[route_type]` to filter by bus, sorting by `filter[distance]`,  `filter[limit]` to get a certain number of stops, and `fields[stop]` to return only the attributes the app uses
````bash
BusStops/API/
- APIClient.swift # server requests
````

#### Views

[/LocationManager.swift](https://github.com/yennyF/BusStops/blob/182695747c373159e8689113a5fb1e9cd70bfcb8/BusStops/LocationManager.swift) handles location permission and gets the user's current position from Core Location. The permission is requested when the user taps Enter on the welcome screen, and the location is injected into the environment so other views can use it without passing it down manually.

[/Views/NearbyStops](https://github.com/yennyF/BusStops/tree/182695747c373159e8689113a5fb1e9cd70bfcb8/BusStops/Views/NearbyStops) receives a location parameter, loads the nearby bus stops near it, and passes them to StopList and StopMap, which work independently. The location can be any location, not just the user's current one, which makes the view easy to test or a future feature search any location. 
````bash
BusStops/Views/NearbyStops
- NearbyStopsView.swift # main view 
- StopCard.swift # one item of the list
- StopList.swift # shows the bus stops in a sorted list
- StopMap.swift # shows the bus stops on a map
- ...
````

[/Views/StopDetail](https://github.com/yennyF/BusStops/tree/182695747c373159e8689113a5fb1e9cd70bfcb8/BusStops/Views/StopDetail) opens when you tap a stop in the list, opening it from the map is not implemented. This view is unfinished: it should show the stop's routes and departures.
````bash
BusStops/Views/StopDetail
- StopDetailView.swift # main view 
- ...
````

The views also handles loading, empty, and error states, with a skeleton while loading.

<div align="center">
    <p align="row">
        <img src="Screenshots/stop_list_skeleton.png" width="200">
        <img src="Screenshots/errors.png" width="200">
    </p>
</div>

#### Tests
Each view can be tested on its own in Xcode Previews. I created sample locations and stops, so the previews don't depend on the real API or the user's location.
````swift
#Preview {
    NavigationStack {
        StopList(
            stops: [Stop.sample, Stop.sample, Stop.sample],
            isLoading: false
        )
        .environment(LocationManager.sample)
    }
}
````

#### Small detours along the way

`GET /stops` returns stops for every type of vehicle, and several subway stops belong to the same station (`parent_station`). At first I got confused trying to make sense of all of them. Then I realized the app only needed bus stops, so I filtered by bus, which made it much simpler.

## What I would like to improve

- Fetch the routes and departures for each stop and show them in the detail view.
- Open the detail view when tapping a stop on the map.