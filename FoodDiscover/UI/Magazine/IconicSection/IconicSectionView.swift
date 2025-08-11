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

struct IconicSectionView: View {
    
    let foodIconicList: [FoodItemViewData]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Featured Today")
                .font(.title3)
                .fontWeight(.semibold)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(foodIconicList, id: \.id) {
                        FoodIconicView(foodItem: $0)
                    }
                }
            }
        }
        .scrollClipDisabled()
    }
}

#Preview {
    IconicSectionView(foodIconicList: [])
}
