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

struct FoodItem {
    
    let id: String
    let imageString: String
    let foodName: String
    let description: String
    let style: FoodStyle
    let rate: Float
    let trendType: TrendType
    let price: Float
    let nation: NationType
    let isFavorite: Bool
}
