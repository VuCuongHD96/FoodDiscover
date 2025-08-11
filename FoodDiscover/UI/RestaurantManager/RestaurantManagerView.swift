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

struct RestaurantManagerView: View {
    
    @ObservedObject private var input: RestaurantManagerViewModel.Input = .init()
    @State var output: RestaurantManagerViewModel.Output = .init()
    private let cancelBag = CancelBag()
    @State private var colorScheme = ColorScheme.light
    
    var body: some View {
        NavigationStack {
            restaurantList
                .navigationTitle("Restaurant Manager")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    FavoriteToggleToolbar(isOn: $input.filterFavorite)
                    DarkLightModeToolbar(colorScheme: $colorScheme)
                }
                .toolbarBackgroundVisibility(.visible, for: .tabBar)
                .navigationDestination(item: $input.restaurantSelected) {
                    RestaurantDetailView(restaurant: $0)
                }
        }
        .environment(\.colorScheme, colorScheme)
        .searchable(
            text: $input.searchText,
            prompt: "Search restaurants..."
        )
        .onAppear {
            let viewModel = RestaurantManagerViewModel()
            output = viewModel.transform(input, cancelBag: cancelBag)
        }
    }
    
    private var restaurantList: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                ForEach(output.restaurantList, id: \.restaurantID) { restaurant in
                    RestaurantRow(restaurantData: restaurant)
                        .frame(maxWidth: .infinity, minHeight: 200)
                        .setupFavoriteButton(
                            edge: 30,
                            padding: 16,
                            isFavorite: restaurant.isFavorite,
                            likeAction: {
                                input.likeTrigger.send(restaurant)
                            }, unLikeAction: {
                                input.unLikeTrigger.send(restaurant)
                            }
                        )
                        .onTapGesture {
                            input.restaurantSelected = restaurant
                        }
                }
            }
            .padding(.horizontal, 8)
        }
    }
}

#Preview {
    RestaurantManagerView()
}
