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

struct FoodItemView: View {
    
    let foodItem: FoodItemViewData
    let likeAction: VoidHandler?
    let unLikeAction: VoidHandler?
    @StateObject private var loader = ImageLoader()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack {
                if let image = loader.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                } else {
                    ProgressView()
                }
            }
            .frame(width: 120, height: 120)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .setupFavoriteButton(
                edge: 20,
                padding: 8,
                isFavorite: foodItem.isFavorite,
                likeAction: likeAction,
                unLikeAction: unLikeAction
            )
 
            Text(foodItem.foodName)
                .lineLimit(1)
                .frame(maxWidth: 120, alignment: .leading)
                .fontWeight(.semibold)
                .padding(.top, 4)
            infoView()
        }
        .onAppear {
            if let imageUrl = foodItem.imageUrl {
                loader.load(from: imageUrl)
            }
        }
    }
    
    private func infoView() -> some View {
        HStack(spacing: 5) {
            Text(String(foodItem.rate))
            Image(systemName: "star.fill")
                .scaledToFill()
            Circle()
                .frame(width: 5, height: 5)
            Text(foodItem.priceString + "$")
        }
        .font(.footnote)
        .fontWeight(.medium)
        .foregroundStyle(.secondary)
    }
}

#Preview {
    FoodItemView(
        foodItem: .sargento,
        likeAction: {
            
        },
        unLikeAction: {
            
        }
    )
}
