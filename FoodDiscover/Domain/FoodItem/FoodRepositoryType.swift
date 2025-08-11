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

typealias FoodRepositoryType = FoodRepositoryGetListType
& FoodRepositoryGetListTrendType
& FoodRepositoryGetListStyleType
& FoodRepositoryFilterType
& FoodRepositoryGetListIDsType

protocol FoodRepositoryGetListType {
    
    func getFoodList() -> [FoodItem]
}

protocol FoodRepositoryGetListTrendType {
 
    func getFoodListExcept(trend: TrendType) -> [FoodItem]
}

protocol FoodRepositoryGetListStyleType {
    
    func getFoodList(style: FoodStyle) -> [FoodItem]
}

protocol FoodRepositoryFilterType {
    
    func getFoodFilterList(searchText: String) -> [FoodItem]
}

protocol FoodRepositoryGetListIDsType {
    
    func getFoodList(foodIDs: [String]) -> [FoodItem]
}
