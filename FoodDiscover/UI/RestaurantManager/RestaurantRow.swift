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

struct RestaurantRow: View {
    
    let restaurantData: RestaurantViewData
    
    var body: some View {
        RestaurantImage(imageURL: restaurantData.imageURL)
            .overlay(alignment: .topLeading) {
                titleView
            }
            .overlay(alignment: .bottomLeading) {
                starView
            }
    }
    
    private var starView: some View {
        HStack(spacing: 0) {
            Text(String(restaurantData.rate))
            Image(systemName: "star.fill")
                .scaledToFill()
        }
        .foregroundStyle(.white)
        .padding(8)
        .fontWeight(.semibold)
    }
    
    private var titleView: some View {
        Text(restaurantData.name)
            .foregroundStyle(.white)
            .font(.title2)
            .fontWeight(.bold)
            .padding(8)
    }
}

#Preview {
    RestaurantRow(restaurantData: .phoRestaurant)
}
