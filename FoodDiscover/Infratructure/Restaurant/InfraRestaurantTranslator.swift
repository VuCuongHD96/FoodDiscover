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

import CoreLocation

struct InfraRestaurantTranslator {
    
    static let storage = StorageManager()
    
    static func createRestaurant(from restaurantEntity: RestaurantEntity) -> Restaurant {
        let location = restaurantEntity.location
        let locationCoordinate = CLLocationCoordinate2D(latitude: location.latitude, longitude: location.longitude)
        
        return .init(
            restaurantID: restaurantEntity.restaurantID,
            name: restaurantEntity.name,
            address: restaurantEntity.address,
            description: restaurantEntity.description,
            menuIDList: restaurantEntity.menuIDList,
            imageString: restaurantEntity.imageString,
            rate: restaurantEntity.rate,
            reviewers: restaurantEntity.reviewers,
            visitors: restaurantEntity.visitors,
            location: locationCoordinate,
            isFavorite: storage.isRestaurantFavorite(id: restaurantEntity.restaurantID),
            video: restaurantEntity.video,
            reviews: createReviewList(from: restaurantEntity.reviews)
        )
    }
    
    static func createRestaurantList(from restaurantEntityList: [RestaurantEntity]) -> [Restaurant] {
        restaurantEntityList.map(createRestaurant)
    }
    
    private static func createReview(from reviewEntiry: ReviewEntity) -> Review {
        .init(rate: reviewEntiry.rate, comment: reviewEntiry.comment)
    }
    
    private static func createReviewList(from reviewEntiryList: [ReviewEntity]) -> [Review] {
        reviewEntiryList.map(createReview)
    }
}
