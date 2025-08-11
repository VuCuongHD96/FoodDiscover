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

struct FoodItemViewData {
    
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
    
    var imageUrl: URL? {
        URL(string: imageString)
    }
    var priceString: String {
        String(format: "%.1f", price)
    }
    
    static var defaultValue: Self {
        .init(
            id: "1",
            imageString: "https://burgerking.vn/media/seo-image/imgpsh_fullsize_anim.png",
            foodName: "Burger King",
            description: "Burger King Corporation (BK, stylized in all caps) is an American multinational chain of hamburger fast food restaurants.",
            style: .fastFood,
            rate: 4.5,
            trendType: .normal,
            price: 1.8,
            nation: .american,
            isFavorite: true
        )
    }
    
    static var foodTrend: Self {
        .init(
            id: "2",
            imageString: "https://www.akfood.vn/wp-content/uploads/2024/07/image4.jpg",
            foodName: "Vietnamese Pho Special",
            description: "Special pho, an exceptional version of the beloved Vietnamese noodle soup, is more than just a dish—it’s an experience that embodies culinary artistry and cultural pride.",
            style: .soup,
            rate: 4.5,
            trendType: .trending,
            price: 10,
            nation: .american,
            isFavorite: false
        )
    }
    
    static var sargento: Self {
        .init(
            id: "7",
            imageString: "https://www.sargento.com/assets/Uploads/Recipe/Image/cheddarbaconcheeseburger__FocusFillWyIwLjAwIiwiMC4wMCIsODAwLDQ3OF0_CompressedW10.jpg",
            foodName: "Classic Cheeseburger",
            description: "Juicy beef patty with cheese, lettuce, and special sauce",
            style: .fastFood,
            rate: 4.3,
            trendType: .normal,
            price: 9.99,
            nation: .american,
            isFavorite: true
        )
    }
}
