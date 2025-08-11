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

struct RestaurantImage: View {
    
    let imageURL: URL?
    @StateObject private var loader = ImageLoader()
    
    var body: some View {
        
        VStack {
            if let image = loader.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                ProgressView()
            }
        }
        .clipped()
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .onAppear {
            if let imageURL {
                loader.load(from: imageURL)
            }
        }
    }
}
