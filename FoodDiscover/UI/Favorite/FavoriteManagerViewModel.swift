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

struct FavoriteManagerViewModel {
    
    let favoriteManagerUseCase = FavoriteManagerUseCase()
    let storageManager = StorageManager()
    
    class Input: ObservableObject {
        @Published var searchText = ""
        let reloadData = PassthroughSubject<Void, Never>()
        let likeTrigger = PassthroughSubject<FoodItemViewData, Never>()
        let unLikeTrigger = PassthroughSubject<FoodItemViewData, Never>()
        @Published var filterFavorite = false
        @Published var countrySelected: CountryItem?
    }
    
    @Observable
    class Output {
        var foodList: [FoodItemViewData] = []
    }
    
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        let output = Output()

        let triggerOne = Publishers.CombineLatest3(
            input.$searchText,
            input.$filterFavorite,
            input.$countrySelected
        )
        
        let triggerTwo = input.reloadData
            .map {
                (input.searchText,
                input.filterFavorite,
                input.countrySelected)
            }
        
        Publishers.Merge(triggerOne, triggerTwo)
        .map { searchText, isFavorite, country in
            var foodFilterList = favoriteManagerUseCase.getFoodFilterList(searchText: searchText)
            
            if isFavorite {
                foodFilterList = foodFilterList .filter {
                    $0.isFavorite == isFavorite
                }
            }
            
            if let country = country, country.name != "All" {
                foodFilterList = foodFilterList.filter {
                    $0.nation.rawValue == country.name
                }
            }
            
            return foodFilterList
        }
        .map(UIFoodTranslator.createFoodItemViewDataList)
        .assign(to: \.foodList, on: output)
        .store(in: cancelBag)
        
        input.likeTrigger
            .sink {
                storageManager.saveFood(id: $0.id, isFavorite: true)
                input.reloadData.send()
            }
            .store(in: cancelBag)
        
        input.unLikeTrigger
            .sink {
                storageManager.saveFood(id: $0.id, isFavorite: false)
                input.reloadData.send()
            }
            .store(in: cancelBag)
        
        return output
    }
}
