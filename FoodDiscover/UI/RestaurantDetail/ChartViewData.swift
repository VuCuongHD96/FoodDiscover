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

struct VisitorChartViewData: Identifiable, Hashable {
    
    let id = UUID().uuidString
    let day: String
    let view: Int
    
    static var exampleData: [Self] {
        [
            .init(day: "Mon", view: 250),
            .init(day: "Tue", view: 300),
            .init(day: "Wed", view: 450),
            .init(day: "Thu", view: 500),
            .init(day: "Fri", view: 700),
            .init(day: "Sat", view: 900),
            .init(day: "Sun", view: 600),
        ]
    }
}
