/*
 RMIT University Vietnam
 Course: COSC3062|COSC3063 iPhone Software Engineering
 Semester: 2025B
 Assessment: Assignment 1
 Author: Your name (e.g. Nguyen Van Minh)
 ID: Your student id (e.g. 1234567)
 Created  date: dd/mm/yyyy (e.g. 31/07/2024)
 Last modified: dd/mm/yyyy (e.g. 05/08/2024)
 Acknowledgement: Acknowledge the resources that you use here.
 */

import SwiftUI
import MapKit

struct MapSingleItemView: View {
    
    var restaurant: RestaurantViewData
    @State var position = MapCameraPosition.automatic
    
    var body: some View {
        Map(position: $position) {
            Marker(restaurant.name, coordinate: restaurant.location)
        }
        .overlay {
            Color.blue.opacity(0.1)
                .ignoresSafeArea()
        }
        .overlay(alignment: .bottomTrailing) {
            Button {
                openAppleMaps()
            } label: {
                Image(systemName: "arrow.triangle.turn.up.right.diamond.fill")
                    .resizable()
                    .foregroundStyle(.pink)
                    .frame(width: 40, height: 40)
                    .padding(8)
            }
        }
        .onAppear {
            let coordinate = restaurant.location
            let region = MKCoordinateRegion.init(center: coordinate, span: .high)
            position = MapCameraPosition.region(region)
        }
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    
    func openAppleMaps() {
        let rmitLocation = CLLocationCoordinate2D(latitude: 10.729253, longitude: 106.693908)
        let rmitMapItem = MKMapItem(placemark: MKPlacemark(coordinate: rmitLocation))
        rmitMapItem.name = "RMIT University"

        let destinationLocation = restaurant.location
        let destinationMapItem = MKMapItem(placemark: MKPlacemark(coordinate: destinationLocation))
        destinationMapItem.name = restaurant.name
        
        MKMapItem.openMaps(with: [rmitMapItem, destinationMapItem], launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving])
    }
}


#Preview {
    MapSingleItemView(restaurant: .phoRestaurant)
}


extension MKCoordinateSpan {
    
    static var high: Self {
        .init(latitudeDelta: 0.01, longitudeDelta: 0.01)
    }
}
