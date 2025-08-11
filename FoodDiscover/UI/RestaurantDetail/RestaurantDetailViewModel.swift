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

import Combine
import Observation

struct RestaurantDetailViewModel: ViewModelType {
    
    let restaurant: RestaurantViewData
    let storageManager = StorageManagerUseCase()
    let restaurantDetailUseCase = RestaurantDetailUseCase()
    
    class Input: ObservableObject {
        let loadTrigger = PassthroughSubject<Void, Never>()
        let restaurantLikeTrigger = PassthroughSubject<RestaurantViewData, Never>()
        let restaurantUnLikeTrigger = PassthroughSubject<RestaurantViewData, Never>()
        let foodLikeTrigger = PassthroughSubject<FoodItemViewData, Never>()
        let foodUnLikeTrigger = PassthroughSubject<FoodItemViewData, Never>()
        @Published var selectedSegment: SegmentCase = .map
    }
    
    class Output: ObservableObject {
        @Published var restaurantResult: RestaurantViewData?
        @Published var menuList: [FoodItemViewData] = []
    }
    
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        let output = Output()
        
        Just(restaurant)
            .sink {
                output.restaurantResult = $0
            }
            .store(in: cancelBag)
        
        let likeTriggerDone = input.restaurantLikeTrigger
            .handleEvents(receiveOutput: {
                storageManager.saveRestaurant(id: $0.restaurantID, isFavorite: true)
            })
        
        let unLikeTriggerDone = input.restaurantUnLikeTrigger
            .handleEvents(receiveOutput: {
                storageManager.saveRestaurant(id: $0.restaurantID, isFavorite: false)
            })
        
        let restaurantResultPublisher = Publishers.Merge(
            likeTriggerDone,
            unLikeTriggerDone
        ).map {
            storageManager.isRestaurantFavorite(id: $0.restaurantID)
        }.map {
            var copyRestaurant = restaurant
            copyRestaurant.isFavorite = $0
            return copyRestaurant
        }
        
        restaurantResultPublisher
            .sink {
                output.restaurantResult = $0
            }
            .store(in: cancelBag)
        
        let foodLikeTriggerDone = input.foodLikeTrigger
            .handleEvents(receiveOutput: {
                storageManager.saveFood(id: $0.id, isFavorite: true)
            })
            .mapToVoid()
        
        let foodUnLikeTriggerDone = input.foodUnLikeTrigger
            .handleEvents(receiveOutput: {
                storageManager.saveFood(id: $0.id, isFavorite: false)
            })
            .mapToVoid()
        
        let reloadMenuPublisher = Publishers.Merge3(
            input.loadTrigger,
            foodLikeTriggerDone,
            foodUnLikeTriggerDone
        )
        
        reloadMenuPublisher
            .map {
                restaurant.menuIDList
            }
            .map(restaurantDetailUseCase.getFoodList)
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.menuList, on: output)
            .store(in: cancelBag)
        
        return output
    }
}
