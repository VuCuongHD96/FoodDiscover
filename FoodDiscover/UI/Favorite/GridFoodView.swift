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

struct GridFoodView: View {
    
    let columns: [GridItem]
    let foodList: [FoodItemViewData]
    let likeAction: FoodHandler?
    let unLikeAction: FoodHandler?
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVGrid(columns: columns) {
                ForEach(foodList, id: \.id) { food in
                    FoodItemView(
                        foodItem: food,
                        likeAction: {
                            likeAction?(food)
                        },
                        unLikeAction: {
                            unLikeAction?(food)
                        }
                    )
                }
            }
        }
    }
}
