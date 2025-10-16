//
//  MapViewPage.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-09-22.
//

import SwiftUI
import MapKit

struct MapViewPage: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 43.6532, longitude: -79.3832), // Example: Toronto
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )

    var body: some View {
        Map(coordinateRegion: $region, annotationItems: [RestaurantLocation.example]) { location in
            MapMarker(coordinate: location.coordinate, tint: .red)
        }
        .edgesIgnoringSafeArea(.all)
        .navigationTitle("📍 Location")
    }
}

struct RestaurantLocation: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D

    static let example = RestaurantLocation(
        name: "My Restaurant",
        coordinate: CLLocationCoordinate2D(latitude: 43.6532, longitude: -79.3832) // Toronto
    )
}
