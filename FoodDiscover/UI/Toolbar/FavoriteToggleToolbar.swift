//
//  FavoriteToggleToolbar.swift
//  FoodDiscover
//
//  Created by sun on 6/8/25.
//

import SwiftUI

struct FavoriteToggleToolbar: ToolbarContent {
   
    @Binding var isOn: Bool
    
    var body: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            Toggle("", isOn: $isOn)
                .toggleStyle(FoodToggleStyle())
        }
    }
}
