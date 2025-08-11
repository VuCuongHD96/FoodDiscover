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

import Foundation
import SwiftUI

struct DarkLightModeToolbar: ToolbarContent {
    
    @Binding var colorScheme: ColorScheme
    
    var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            switch colorScheme {
            case .dark:
                darkModeButton
            case .light:
                lightModeButton
            @unknown default:
                EmptyView()
            }
        }
    }
    
    private var darkModeButton: some View {
        Button {
            colorScheme = .light
        } label: {
            Image("darkMode")
        }
    }
    
    private var lightModeButton: some View {
        Button {
            colorScheme = .dark
        } label: {
            Image("lightMode")
        }
    }
}
