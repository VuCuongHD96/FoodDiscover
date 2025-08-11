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

struct ReviewListView: View {
    
    let reviews: [ReviewViewData]
    
    var body: some View {
        VStack(alignment: .leading) {
            ForEach(reviews, id: \.id) { item in
                reviewRow(item)
                    .fontWeight(.semibold)
            }
        }
    }
    
    private func reviewRow(_ item: ReviewViewData) -> some View {
        HStack {
            Image(systemName: "note.text")
                .resizable()
                .frame(width: 40, height: 40)
            VStack(alignment: .leading) {
                HStack {
                    Text(
                        item.rate,
                        format: .number.precision(.fractionLength(1))
                    )
                    FoodCosmosView(rating: item.rate)
                        .starSize(20)
                        .foregroundStyle(.pink)
                }
                
                Text(item.comment)
            }
        }
    }
}

#Preview {
    ReviewListView(
        reviews: [.reviewOne, .reviewTwo, .reviewThree]
    )
}
