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

struct RestaurantManagerViewModel {
    
    let useCase = RestaurantManagerUseCase()
    let storageManager = StorageManagerUseCase()
    
    class Input: ObservableObject {
        @Published var searchText = ""
        let likeTrigger = PassthroughSubject<RestaurantViewData, Never>()
        let unLikeTrigger = PassthroughSubject<RestaurantViewData, Never>()
        let reloadData = PassthroughSubject<Void, Never>()
        @Published var restaurantSelected: RestaurantViewData?
        @Published var filterFavorite = false
    }
    
    @Observable
    class Output {
        var restaurantList: [RestaurantViewData] = []
    }
    
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        let output = Output()

        Publishers.CombineLatest(
            input.$searchText,
            input.$filterFavorite
        )
        .map { searchText, isFavorite in
            if isFavorite {
                useCase.fetchRestaurantFilterList(restaurantName: searchText)
                    .filter {
                        $0.isFavorite == isFavorite
                    }
            } else {
                useCase.fetchRestaurantFilterList(restaurantName: searchText)
            }
        }
        .map(UIRestaurantTranslator.createRestaurantViewDataList)
        .assign(to: \.restaurantList, on: output)
        .store(in: cancelBag)
        
        input.likeTrigger
            .sink {
                storageManager.saveRestaurant(id: $0.restaurantID, isFavorite: true)
                input.reloadData.send()
            }
            .store(in: cancelBag)
        
        input.unLikeTrigger
            .sink {
                storageManager.saveRestaurant(id: $0.restaurantID, isFavorite: false)
                input.reloadData.send()
            }
            .store(in: cancelBag)
        
        input.reloadData
            .map {
                useCase.fetchRestaurantFilterList(restaurantName: input.searchText)
            }
            .map(UIRestaurantTranslator.createRestaurantViewDataList)
            .assign(to: \.restaurantList, on: output)
            .store(in: cancelBag)
        
        return output
    }
}
