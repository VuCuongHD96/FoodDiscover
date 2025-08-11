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

struct FoodRepositoryMock: FoodRepositoryType {
    
    func getFoodList(foodIDs: [String]) -> [FoodItem] {
        let foodList = getFoodList()
        return foodList.filter {
            foodIDs.contains($0.id)
        }
    }
 
    func getFoodFilterList(searchText: String) -> [FoodItem] {
        let foodList = getFoodList()
        return foodList.filter {
            $0.foodName.contains(searchText)
        }
    }
    
    func getFoodList(style: FoodStyle) -> [FoodItem] {
        let foodList = getFoodList()
        return foodList.filter {
            $0.style == style
        }
    }
    
    func getFoodListExcept(trend: TrendType) -> [FoodItem] {
        let foodList = getFoodList()
        return foodList.filter {
            $0.trendType != trend
        }
    }
    
    func getFoodList() -> [FoodItem] {
        guard let path = Bundle.main.path(forResource: "foodData", ofType: "json") else {
            print("Couldn't find JSON file")
            return []
        }
        
        do {
            let url = URL(fileURLWithPath: path)
            
            let data = try Data(contentsOf: url)
            
            let decoder = JSONDecoder()
            let foodItemEntiries = try decoder.decode([FoodItemEntiry].self, from: data)
            
            return InfraFoodItemTranslator.createFoodItemList(from: foodItemEntiries)
        } catch {
            print("Error decoding JSON: \(error)")
            return []
        }
    }
}
