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

struct FoodIconicView: View {
    
    let foodItem: FoodItemViewData
    
    var body: some View {
        
        AsyncImage(url: foodItem.imageUrl) { image in
            image
                .resizable()
        } placeholder: {
            ProgressView()
        }
        .frame(width: 300, height: 200)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay {
            Text(foodItem.foodName)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
        }
        .overlay(alignment: .bottomLeading) {
            infoView()
        }
        .overlay(alignment: .topLeading) {
            Text(foodItem.trendType.rawValue)
                .font(.headline)
                .foregroundStyle(.white)
                .padding(4)
                .background(.gray.opacity(0.8))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding(8)
        }
    }
    
    private func infoView() -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 4) {
                Text(String(foodItem.rate))
                Image(systemName: "star.fill")
                    .scaledToFill()
                Circle()
                    .frame(width: 5, height: 5)
                Text(foodItem.priceString + "$")
                Circle()
                    .frame(width: 5, height: 5)
                Text(foodItem.nation.rawValue)
            }
        }
        .font(.footnote)
        .fontWeight(.medium)
        .foregroundStyle(.white)
        .padding(8)
    }
}

#Preview {
    FoodIconicView(foodItem: .foodTrend)
}
