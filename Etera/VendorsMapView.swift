//
//  ContentView.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 19/12/2025.
//

import SwiftUI
import MapKit

struct VendorsMapView: View {
    
    private let location = CLLocationCoordinate2D(
        latitude: 25.1972,
        longitude: 55.2744
    )
    
    @State private var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 25.1972, longitude: 55.2744),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)))
    
    var body: some View {
        Map(position: $position)
            .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    VendorsMapView()
}
