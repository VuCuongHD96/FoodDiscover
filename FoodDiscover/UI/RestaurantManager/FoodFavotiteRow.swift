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

struct FoodFavotiteRow: View {
    
    let foodItem: FoodItemViewData
    
    var body: some View {
        content
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(.gray, lineWidth: 1)
            )
    }
    
    private var content: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                imageView
                titleView
            }
            HStack(spacing: 0) {
                Rectangle()
                    .frame(width: 90, height: 1)
                infoView()
            }
        }
    }
    
    private var imageView: some View {
        AsyncImage(url: foodItem.imageUrl) { image in
            image
                .resizable()
        } placeholder: {
            ProgressView()
        }
        .frame(width: 90, height: 90)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    
    private var titleView: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(foodItem.foodName)
                    .font(.title3)
                    .fontWeight(.semibold)
                Spacer()
                Image(systemName: "heart")
            }
            Text(foodItem.description)
                .lineLimit(2)
                .font(.callout)
                .fontWeight(.medium)
        }
    }
    
    private func infoView() -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 8) {
                HStack(spacing: 0) {
                    Text(String(foodItem.rate))
                    Image(systemName: "star.fill")
                        .scaledToFill()
                }
                Circle()
                    .frame(width: 5, height: 5)
                Text("\(foodItem.priceString)$")
                Circle()
                    .frame(width: 5, height: 5)
                Text(foodItem.nation.rawValue)
            }
        }
        .font(.footnote)
        .fontWeight(.medium)
        .padding(8)
    }
}

#Preview {
    FoodFavotiteRow(foodItem: .defaultValue)
}
