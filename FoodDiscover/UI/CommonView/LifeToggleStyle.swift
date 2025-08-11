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

struct FoodToggleStyle: ToggleStyle {
    
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
            Spacer()
            RoundedRectangle(cornerRadius: 16)
                .fill(.white)
                .frame(width: 60, height: 30)
                .overlay(
                    Group {
                        if configuration.isOn {
                            likeButton
                        } else {
                            unLikeButton
                        }
                    }.padding(3)
                        .offset(x: configuration.isOn ? 10 : -10)
                        .animation(
                            .easeInOut(duration: 0.2),
                            value: configuration.isOn
                        )
                )
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(style: StrokeStyle(lineWidth: 2))
                        .frame(width: 60, height: 30)
                }
               
        }
        .foregroundStyle(.pink)
        .onTapGesture {
            configuration.isOn.toggle()
        }
    }
    
    private var unLikeButton: some View {
        Image(systemName: "heart")
            .resizable()
            .frame(width: 25, height: 25)
    }
    
    private var likeButton: some View {
        Image(systemName: "heart.fill")
            .resizable()
            .frame(width: 25, height: 25)
    }
}

#Preview {
    
    @Previewable
    @State var isOn = false
    Toggle("", isOn: $isOn)
        .toggleStyle(FoodToggleStyle())
}
