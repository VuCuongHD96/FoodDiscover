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

struct RestaurantRepositoryMock: RestaurantRepositoryType {
  
    func fetchRestaurantFilterList(restaurantName: String) -> [Restaurant] {
        let restaurantList = fetchRestaurantList()
        return restaurantList.filter {
            $0.name.contains(restaurantName)
        }
    }
    
    func fetchRestaurantList() -> [Restaurant] {
        guard let path = Bundle.main.path(forResource: "restaurantData", ofType: "json") else {
            print("Couldn't find JSON file")
            return []
        }
        
        do {
            let url = URL(fileURLWithPath: path)
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let restaurantEntities = try decoder.decode([RestaurantEntity].self, from: data)
            return InfraRestaurantTranslator.createRestaurantList(from: restaurantEntities)
        } catch {
            print("Error decoding JSON: \(error)")
            return []
        }
    }
}
