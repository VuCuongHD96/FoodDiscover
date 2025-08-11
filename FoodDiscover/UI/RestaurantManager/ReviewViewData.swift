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

struct ReviewViewData: Hashable, Identifiable {
    let id = UUID().uuidString
    let rate: Double
    let comment: String
}

extension ReviewViewData {
    
    static var reviewOne: Self {
        .init(rate: 1.4, comment: "Amazing BBQ experience! The meats were tender, and the sides were delicious.")
    }
    
    static var reviewTwo: Self {
        .init(rate: 3.2, comment: "Loved the interactive grilling and vibrant vibe. Staff were super attentive!")
    }
    
    static var reviewThree: Self {
        .init(rate: 4.5, comment: "Great flavors, especially the bulgogi. A bit crowded, but worth the wait.")
    }
}
