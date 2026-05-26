//
//  DetailScreen.swift
//  Academy Eats
//
//  Created by Muhammad Sandy Prastyo on 11/03/26.
//

import SwiftUI
import MapKit

// Example data structure for locations
struct Location: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
}

// ... in your ContentView ...
let locations = [
    Location(name: "Warung Damar", coordinate: CLLocationCoordinate2D(latitude: -8.728017540116557, longitude: 115.1694723668067))
]

struct DetailScreen: View {
    var data: RestaurantElement
    
    @State private var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: -8.728017540116557, longitude: 115.1694723668067), // the place coordinate
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )
    )
    
    
    var body: some View {
        NavigationStack {
            ZStack{
                VStack {
                    Image(data.image)
                        .resizable()
                        .frame(height: 350)
                        .ignoresSafeArea(edges: .top)
                    Spacer()
                }
                VStack {
                    Spacer()
                    ZStack {
                        Rectangle()
                            .fill(Color(.fourth))
                            .frame(width: .infinity, height: 550)
                            .cornerRadius(40)
                        VStack(alignment: .leading){
                            Text(data.name)
                                .font(.title)
                                .bold()
                                .foregroundColor(.primary)
                                .padding(.top, 20)
                                .padding(.bottom, 4)
                            HStack {
                                Image(systemName: "clock")
                                    .font(.caption)
                                    .foregroundColor(.primary)
                                Text(data.operationalTime)
                                    .font(.caption)
                                    .foregroundColor(.primary)
                            }
                            .padding(.bottom, 4)
                            Text(data.price)
                                .font(.default)
                                .bold()
                                .foregroundColor(.orange)
                                .padding(.bottom, 8)
                            Text(data.description)
                                .font(.caption)
                                .bold()
                                .foregroundColor(.primary)
                                .padding(.bottom, 8)
                            Map(position: $position)
                            {
                                Marker(data.name, coordinate: CLLocationCoordinate2D(latitude: Double(data.latitude) ?? 0.0, longitude: Double(data.longtitude) ?? 0.0))
                            }
                            .frame(width: .infinity, height: 200)
                            Spacer()
                        }
                        .frame(width: .infinity, height: 550)
                        .padding(.horizontal)
                    }
                }
                
            }
//            .toolbar { ToolbarItem { Image(systemName: data.isSaved ? "heart.fill" : "heart")
//                    .foregroundColor(.orange)
//                    .padding()
//            }
//            }
        }.onAppear{
            position = MapCameraPosition.region(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: Double(data.latitude) ?? 0.0, longitude: Double(data.longtitude) ?? 0.0), // the place coordinate
                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                )
            )
        }
    }
}




#Preview {
    DetailScreen(data: restaurant[1])
}
