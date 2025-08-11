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

struct FeatureViewData {
    
    let imageName: String
    let title: String
    let description: String
    
    static var search: Self {
        .init(imageName: "search", title: "Smart Search", description: "Find restaurants by cuisine, mood, or budget")
    }
    
    static var review: Self {
        .init(imageName: "star", title: "Reviews & Ratings", description: "Real feedback from food lovers")
    }
    
    static var location: Self {
        .init(imageName: "location", title: "Nearby Places", description: "Discover hidden gems in your area")
    }
}
