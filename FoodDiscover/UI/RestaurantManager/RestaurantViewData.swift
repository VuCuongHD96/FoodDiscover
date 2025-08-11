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

struct RestaurantViewData: Hashable {
    
    let restaurantID: String
    let name: String
    let address: String
    let description: String
    let menuIDList: [String]
    let imageString: String
    let rate: Double
    let reviewers: Int
    let location: CLLocationCoordinate2D
    var isFavorite: Bool
    let visitorChartList: [VisitorChartViewData]
    let video: String
    let reviews: [ReviewViewData]
    
    var imageURL: URL? {
        URL(string: imageString)
    }
    
    static var phoRestaurant: Self {
        .init(
            restaurantID: "RES001",
            name: "Pho Hanoi Delight",
            address: "123 Nguyen Hue, District 1",
            description: "Authentic Northern Vietnamese cuisine with a modern twist, offering rich pho broths and fresh herbs. Enjoy traditional recipes blended with innovative flavors in a cozy setting. Savor the taste of Hanoi with every bite, served with a smile. Perfect for food lovers seeking a unique dining experience. Located in the heart of District 1, this gem combines heritage and creativity.",
            menuIDList: ["FOOD1", "FOOD17", "FOOD24"],
            imageString: "https://content.phocafe.co.uk/wp-content/uploads/2024/10/Baker-Street-scaled.jpg",
            rate: 2.3,
            reviewers: 123,
            location: .init(
                latitude: 10.775843,
                longitude: 106.701755
            ),
            isFavorite: true,
            visitorChartList: VisitorChartViewData.exampleData,
            video: "https://www.youtube.com/shorts/yIG_prp2Yuc",
            reviews: [.reviewOne, .reviewTwo, .reviewThree]
        )
    }
}

extension CLLocationCoordinate2D: @retroactive Hashable {
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(latitude)
        hasher.combine(longitude)
    }

    public static func == (lhs: CLLocationCoordinate2D, rhs: CLLocationCoordinate2D) -> Bool {
        lhs.latitude == rhs.latitude &&
        lhs.longitude == rhs.longitude
    }
}
