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

struct InfraFoodItemTranslator {
    
    static let storage = StorageManager()
    
    static func createFoodItem(from foodItemEntiry: FoodItemEntiry) -> FoodItem {
        return .init(
            id: foodItemEntiry.id,
            imageString: foodItemEntiry.imageString,
            foodName: foodItemEntiry.foodName,
            description: foodItemEntiry.description,
            style: FoodStyle(rawValue: foodItemEntiry.foodStyle) ?? .snack,
            rate: foodItemEntiry.rate,
            trendType: TrendType(rawValue: foodItemEntiry.trendType) ?? .normal,
            price: foodItemEntiry.price,
            nation: NationType(rawValue: foodItemEntiry.nation) ?? .vietnamese,
            isFavorite: storage.isFoodFavorite(id: foodItemEntiry.id)
        )
    }
    
    static func createFoodItemList(from foodItemEntiryList: [FoodItemEntiry]) -> [FoodItem] {
        foodItemEntiryList.map(createFoodItem)
    }
}
