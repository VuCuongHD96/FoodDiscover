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
import Charts

struct RestaurantDetailView: View {
    
    @ObservedObject private var input: RestaurantDetailViewModel.Input
    @ObservedObject private var output: RestaurantDetailViewModel.Output
    private let cancelBag = CancelBag()
    @Environment(\.dismiss) var dismiss
    private let columns = Array(repeating: GridItem(.adaptive(minimum: .infinity, maximum: .infinity)), count: 3)
    
    init(restaurant: RestaurantViewData) {
        let viewModel = RestaurantDetailViewModel(restaurant: restaurant)
        let input = RestaurantDetailViewModel.Input()
        output = viewModel.transform(input, cancelBag: cancelBag)
        self.input = input
        input.loadTrigger.send()
    }
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            if let restaurant = output.restaurantResult {
                VStack(alignment: .leading, spacing: 8) {
                    imageView(restaurant: restaurant)
                    infoSectionView(restaurant: restaurant)
                    segmentControl
                    segmentContent(restaurant: restaurant)
                        .padding(8)
                    chartView(restaurant: restaurant)
                    featuredVideoSection(restaurant: restaurant)
                        .padding(.horizontal, 8)
                    socialView
                        .padding(.horizontal, 8)
                    bottomViews
                        .padding(.top, 16)
                }
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Image(systemName: "arrowshape.turn.up.backward.circle.fill")
                    .onTapGesture {
                        dismiss()
                    }
            }
        }
    }
    
    private var phoneButton: some View {
        HStack(spacing: 4) {
            Image(systemName: "phone.fill")
            Text("Call Now")
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
        .overlay {
            RoundedRectangle(cornerRadius: 32)
                .stroke(lineWidth: 1)
        }
        .foregroundStyle(.pink)
    }

    private var orderButton: some View {
        HStack(spacing: 4) {
            Image(systemName: "wifi.circle")
            Text("Order Online")
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
        .background(.pink)
        .clipShape(RoundedRectangle(cornerRadius: 32))
    }
    
    private var bottomViews: some View {
        HStack {
            Group {
                phoneButton
                orderButton
            }
        }
        .frame(maxWidth: .infinity)
        .fontWeight(.semibold)
    }
    
    private var socialView: some View {
        HStack(spacing: 32) {
            Group {
                Image("facebook")
                    .resizable()
                    .onTapGesture {
                        openLink(link: "http://facebook.com")
                    }
                Image("instagram")
                    .resizable()
                    .onTapGesture {
                        openLink(link: "https://www.instagram.com")
                    }
                Image("X")
                    .resizable()
                    .onTapGesture {
                        openLink(link: "https://x.com")
                    }
                Image("youtube")
                    .resizable()
                    .onTapGesture {
                        openLink(link: "https://www.youtube.com")
                    }
            }
            .frame(width: 40, height: 40)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 32)
    }
    
    private func featuredVideoSection(restaurant: RestaurantViewData) -> some View {
        Section {
            let imageString = "https://cdnphoto.dantri.com.vn/KMbxaCW4jkw7mB7EmbScJZz-RC0=/2021/06/15/chuan11docx-1623719178507.jpeg"
            let imageUrl = URL(string: imageString)
            return AsyncImage(url: imageUrl) { image in
                image
                    .resizable()
            } placeholder: {
                ProgressView()
            }
            .frame(height: 250)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay {
               Image(systemName: "play.circle.fill")
                    .resizable()
                    .foregroundStyle(.pink)
                    .frame(width: 60, height: 60)
            }
            .onTapGesture {
                openLink(link: restaurant.video)
            }
        } header: {
            Text("Featured Video")
                .font(.title3)
                .fontWeight(.semibold)
        }
    }
    
    private func openLink(link: String) {
        if let url = URL(string: link) {
            UIApplication.shared.open(url, options: [:]) { success in
                if !success {
                    print("Không thể mở URL")
                }
            }
        }
    }
    
    private var segmentControl: some View {
        SegmentedPicker(
            selection: $input.selectedSegment,
            items: SegmentCase.allCases,
            selectionColor: .pink
        ) { item in
            Text(item.rawValue)
                .fontWeight(.bold)
                .foregroundStyle(Color(.label))
        }
    }
    
    private func segmentContent(restaurant: RestaurantViewData) -> AnyView {
        switch input.selectedSegment {
        case .map:
            MapSingleItemView(restaurant: restaurant)
                .frame(height: 200)
                .asAnyView()
        case .menu:
            foodSectionView(menuList: output.menuList)
                .asAnyView()
        case .review:
            ReviewListView(reviews: restaurant.reviews)
                .asAnyView()
        }
    }
    
    private func descriptionText(restaurant: RestaurantViewData) -> some View {
        Text(restaurant.description)
            .padding(8)
            .font(.callout)
    }
    
    private var backButton: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "arrowshape.turn.up.backward.circle.fill")
                .resizable()
        }
    }
    
    private func navigationBar(restaurant: RestaurantViewData) -> some View {
        HStack {
            backButton
                .frame(width: 30, height: 30)
            Spacer()
            Image(systemName: "square.and.arrow.up.circle.fill")
                .resizable()
                .frame(width: 30, height: 30)
            FavoriteButton(
                edge: 20,
                isFavorite: restaurant.isFavorite,
                likeAction: {
                    input.restaurantLikeTrigger.send(restaurant)
                },
                unLikeAction: {
                    input.restaurantUnLikeTrigger.send(restaurant)
                }
            )
        }
        .frame(height: 50)
        .padding(.horizontal, 8)
        .foregroundStyle(.pink)
    }
    
    private func chartView(restaurant: RestaurantViewData) -> some View {
        Section {
            Chart(restaurant.visitorChartList) {
                BarMark(
                    x: .value("Day", $0.day),
                    y: .value("Views", $0.view),
                    width: 20
                )
            }
            .foregroundStyle(.pink)
        } header: {
            Text("Visitor Statistics")
                .font(.title3)
                .fontWeight(.semibold)
        }
        .padding(.horizontal, 8)
    }
    
    private func infoSectionView(restaurant: RestaurantViewData) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text(restaurant.name)
                    .font(.title2)
                    .fontWeight(.semibold)
                Spacer()
                ratingView(restaurant: restaurant)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(.systemBackground))
            .clipShape(
                .rect(
                    topLeadingRadius: 20,
                    bottomLeadingRadius: 0,
                    bottomTrailingRadius: 0,
                    topTrailingRadius: 20
                )
            )
            .padding(.top, -36)
            addressView(restaurant: restaurant)
            descriptionText(restaurant: restaurant)
        }
    }
    
    private func ratingView(restaurant: RestaurantViewData) -> some View {
        HStack(spacing: 4) {
            Image(systemName: "star.fill")
                .foregroundStyle(.yellow)
            Text(
                restaurant.rate,
                format: .number.precision(.fractionLength(1))
            )
            let reviewers = restaurant.reviewers
            let reviewersText = "\(reviewers)"
            Text("(" + reviewersText + ")")
                .foregroundStyle(.secondary)
        }
        .fontWeight(.semibold)
        .padding(4)
        .background(.blue.opacity(0.2))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    
    private func descriptionView(restaurant: RestaurantViewData) -> some View {
        HStack {
            Image(systemName: "text.alignright")
            Text(restaurant.description)
                .lineLimit(nil)
        }
    }
    
    private func addressView(restaurant: RestaurantViewData) -> some View {
        HStack {
            Image(systemName: "location.north.circle.fill")
                .foregroundStyle(.pink)
            Text(restaurant.address)
        }
        .fontWeight(.semibold)
        .padding(.horizontal, 8)
    }
    
    private func foodSectionView(menuList: [FoodItemViewData]) -> some View {
        GridFoodView(
            columns: columns,
            foodList: menuList,
            likeAction: {
                input.foodLikeTrigger.send($0)
            }, unLikeAction: {
                input.foodUnLikeTrigger.send($0)
            }
        )
    }
    
    private func imageView(restaurant: RestaurantViewData) -> some View {
        RestaurantImage(imageURL: restaurant.imageURL)
            .frame(maxWidth: .infinity, minHeight: 300)
            .overlay(alignment: .top) {
                navigationBar(restaurant: restaurant)
                    .padding(.top, 44)
            }
    }
}

#Preview {
    NavigationStack {
        RestaurantDetailView(restaurant: .phoRestaurant)
    }
}

extension View {
    func asAnyView() -> AnyView {
        return AnyView(self)
    }
}
