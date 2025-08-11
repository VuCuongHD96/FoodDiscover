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

struct UIRestaurantTranslator {
    
    static func createRestaurantViewData(from restaurant: Restaurant) -> RestaurantViewData {
        let days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
        
        let visitorChartList = zip(days, restaurant.visitors)
            .map(VisitorChartViewData.init)
        
        return .init(
            restaurantID: restaurant.restaurantID,
            name: restaurant.name,
            address: restaurant.address,
            description: restaurant.description,
            menuIDList: restaurant.menuIDList,
            imageString: restaurant.imageString,
            rate: restaurant.rate,
            reviewers: restaurant.reviewers,
            location: restaurant.location,
            isFavorite: restaurant.isFavorite,
            visitorChartList: visitorChartList,
            video: restaurant.video,
            reviews: createReviewViewDataList(from: restaurant.reviews)
        )
    }
    
    static func createRestaurantViewDataList(from restaurantList: [Restaurant]) -> [RestaurantViewData] {
        restaurantList.map(createRestaurantViewData)
    }
    
    private static func createReviewViewData(from review: Review) -> ReviewViewData {
        .init(rate: review.rate, comment: review.comment)
    }
    
    private static func createReviewViewDataList(from reviewList: [Review]) -> [ReviewViewData] {
        reviewList.map(createReviewViewData)
    }
}
