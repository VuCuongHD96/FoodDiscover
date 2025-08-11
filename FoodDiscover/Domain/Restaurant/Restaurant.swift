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

struct Restaurant {
    
    let restaurantID: String
    let name: String
    let address: String
    let description: String
    let menuIDList: [String]
    let imageString: String
    let rate: Double
    let reviewers: Int
    let visitors: [Int]
    let location: CLLocationCoordinate2D
    let isFavorite: Bool
    let video: String
    let reviews: [Review]
}
