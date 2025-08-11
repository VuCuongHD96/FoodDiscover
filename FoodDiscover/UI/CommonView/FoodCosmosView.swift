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
import Cosmos

struct FoodCosmosView: UIViewRepresentable {
    var rating: Double
    var starSize: Double = 13
    
    func makeUIView(context: Context) -> CosmosView {
        CosmosView()
    }
    
    func updateUIView(_ uiView: CosmosView, context: Context) {
        uiView.rating = rating
        uiView.setContentHuggingPriority(.defaultHigh, for: .vertical)
        uiView.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        uiView.settings.starSize = starSize
        uiView.settings.filledImage = UIImage(named: "filledstar")
        uiView.settings.emptyImage = UIImage(named: "emptystar")
    }
}

extension FoodCosmosView {
    public func starSize(_ starSize: Double) -> FoodCosmosView {
        var result = self
        result.starSize = starSize
        return result
    }
}

struct FoodCosmosView_Previews: PreviewProvider {
    static var previews: some View {
        ForEach(0...5, id: \.self) { item in
            FoodCosmosView(rating: Double(item))
        }
        .previewLayout(.sizeThatFits)
    }
}
