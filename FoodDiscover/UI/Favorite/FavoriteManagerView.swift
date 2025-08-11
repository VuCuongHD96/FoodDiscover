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

struct FavoriteManagerView: View {
    
    @ObservedObject private var input: FavoriteManagerViewModel.Input = .init()
    @State var output: FavoriteManagerViewModel.Output = .init()
    private let cancelBag = CancelBag()
    private let columns = Array(repeating: GridItem(.adaptive(minimum: .infinity, maximum: .infinity)), count: 3)
    @State private var colorScheme = ColorScheme.light
    
    var body: some View {
        NavigationStack {
            CountryListView {
                input.countrySelected = $0
            }
            .padding(.vertical, 4)
            GridFoodView(
                columns: columns,
                foodList: output.foodList,
                likeAction: {
                    input.likeTrigger.send($0)
                },
                unLikeAction: {
                    input.unLikeTrigger.send($0)
                }
            )
            .navigationTitle("Favorite")
            .navigationBarTitleDisplayMode(.inline)
            .padding(.horizontal, 8)
            .toolbar {
                FavoriteToggleToolbar(isOn: $input.filterFavorite)
                DarkLightModeToolbar(colorScheme: $colorScheme)
            }
            .toolbarBackgroundVisibility(.visible, for: .tabBar)
        }
        .environment(\.colorScheme, colorScheme)
        .searchable(
            text: $input.searchText,
            prompt: "Search dishes..."
        )
        .onAppear {
            let viewModel = FavoriteManagerViewModel()
            output = viewModel.transform(input, cancelBag: cancelBag)
        }
    }
}

#Preview {
    FavoriteManagerView()
}
