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

struct MagazineView: View {
    
    let input: MagazineViewModel.Input = .init()
    @State var output: MagazineViewModel.Output = .init()
    private let cancelBag = CancelBag()
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            Group {
                IconicSectionView(foodIconicList: output.foodIconicList)
                foodSectionListView()
            }
            .padding(.horizontal)
        }
        .onAppear {
            let viewModel = MagazineViewModel()
            output = viewModel.transform(input, cancelBag: cancelBag)
            input.loadTrigger.send()
        }
    }
    
    private func foodSectionListView() -> some View {
        let sections = [
            FoodSection(headerTitle: "Soup", foodList: output.foodSoupList),
            FoodSection(headerTitle: "Main Course", foodList: output.foodMainCourseList),
            FoodSection(headerTitle: "Appetizer", foodList: output.foodAppetizerList),
            FoodSection(headerTitle: "Dessert", foodList: output.foodDessertList),
            FoodSection(headerTitle: "Fast Food", foodList: output.foodFastFoodList),
            FoodSection(headerTitle: "Fine Dining", foodList: output.foodFineDiningList),
            FoodSection(headerTitle: "Dessert & Drinks", foodList: output.foodDessertDrinksList)
        ]
        
        return VStack(spacing: 16) {
            ForEach(sections, id: \.headerTitle) { section in
                FoodSectionView(
                    headerTitle: section.headerTitle,
                    foodList: section.foodList,
                    likeAction: { input.likeTrigger.send($0) },
                    unLikeAction: { input.unLikeTrigger.send($0) }
                )
            }
        }
    }
}

#Preview {
    MagazineView()
}
