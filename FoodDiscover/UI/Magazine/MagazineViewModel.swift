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

struct MagazineViewModel: ViewModelType {
    
    let foodUseCase: FoodUseCaseType = FoodUseCase()
    let storageManager = StorageManager()

    struct Input {
        let loadTrigger = PassthroughSubject<Void, Never>()
        let likeTrigger = PassthroughSubject<FoodItemViewData, Never>()
        let unLikeTrigger = PassthroughSubject<FoodItemViewData, Never>()
    }
    
    @Observable
    class Output {
        var foodIconicList: [FoodItemViewData] = []
        var foodSoupList: [FoodItemViewData] = []
        var foodMainCourseList: [FoodItemViewData] = []
        var foodAppetizerList: [FoodItemViewData] = []
        var foodDessertList: [FoodItemViewData] = []
        var foodSnackList: [FoodItemViewData] = []
        var foodFastFoodList: [FoodItemViewData] = []
        var foodFineDiningList: [FoodItemViewData] = []
        var foodDessertDrinksList: [FoodItemViewData] = []
    }
    
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        let output = Output()
        
        input.loadTrigger
            .map {
                foodUseCase.getFoodListExcept(trend: .normal)
            }
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.foodIconicList, on: output)
            .store(in: cancelBag)
        
        input.loadTrigger
            .map {
                foodUseCase.getFoodList(style: .soup)
            }
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.foodSoupList, on: output)
            .store(in: cancelBag)
        
        input.loadTrigger
            .map {
                foodUseCase.getFoodList(style: .mainCourse)
            }
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.foodMainCourseList, on: output)
            .store(in: cancelBag)
        
        input.loadTrigger
            .map {
                foodUseCase.getFoodList(style: .appetizer)
            }
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.foodAppetizerList, on: output)
            .store(in: cancelBag)
        
        input.loadTrigger
            .map {
                foodUseCase.getFoodList(style: .dessert)
            }
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.foodDessertList, on: output)
            .store(in: cancelBag)
        
        input.loadTrigger
            .map {
                foodUseCase.getFoodList(style: .snack)
            }
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.foodSnackList, on: output)
            .store(in: cancelBag)

        input.loadTrigger
            .map {
                foodUseCase.getFoodList(style: .fastFood)
            }
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.foodFastFoodList, on: output)
            .store(in: cancelBag)

        input.loadTrigger
            .map {
                foodUseCase.getFoodList(style: .fineDining)
            }
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.foodFineDiningList, on: output)
            .store(in: cancelBag)

        input.loadTrigger
            .map {
                foodUseCase.getFoodList(style: .dessertDrinks)
            }
            .map(UIFoodTranslator.createFoodItemViewDataList)
            .assign(to: \.foodDessertDrinksList, on: output)
            .store(in: cancelBag)
        
        input.likeTrigger
            .sink {
                storageManager.saveFood(id: $0.id, isFavorite: true)
                input.loadTrigger.send()
            }
            .store(in: cancelBag)
        
        input.unLikeTrigger
            .sink {
                storageManager.saveFood(id: $0.id, isFavorite: false)
                input.loadTrigger.send()
            }
            .store(in: cancelBag)
              
        return output
    }
}
