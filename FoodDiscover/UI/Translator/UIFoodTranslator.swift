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

import Foundation

struct UIFoodTranslator {
    
    static func createFoodItemViewData(from foodItem: FoodItem) -> FoodItemViewData {
        .init(
            id: foodItem.id,
            imageString: foodItem.imageString,
            foodName: foodItem.foodName,
            description: foodItem.description,
            style: foodItem.style,
            rate: foodItem.rate,
            trendType: foodItem.trendType,
            price: foodItem.price,
            nation: foodItem.nation,
            isFavorite: foodItem.isFavorite
        )
    }
    
    static func createFoodItemViewDataList(from foodItemList: [FoodItem]) -> [FoodItemViewData] {
        foodItemList.map(createFoodItemViewData)
    }
}
