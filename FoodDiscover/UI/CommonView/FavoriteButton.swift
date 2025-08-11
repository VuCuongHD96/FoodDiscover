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

struct FavoriteButton: View {
    
    let edge: CGFloat
    let isFavorite: Bool
    let likeAction: VoidHandler?
    let unLikeAction: VoidHandler?
    
    var body: some View {
        let edgePlus = edge + edge * 0.3
        return Group {
            if isFavorite {
                likeButton
            } else {
                unLikeButton
            }
        }
        .background {
            likeButton
                .frame(width: edgePlus, height: edgePlus)
                .foregroundStyle(.white)
            
        }
        .frame(width: edge, height: edge)
        .foregroundStyle(.red)
    }
    
    private var unLikeButton: some View {
        Image(systemName: "heart")
            .resizable()
            .onTapGesture {
                likeAction?()
            }
    }
    
    private var likeButton: some View {
        Image(systemName: "heart.fill")
            .resizable()
            .onTapGesture {
                unLikeAction?()
            }
    }
}

#Preview {
    
    @Previewable
    @State var isFavorite: Bool = false
    
    FavoriteButton(
        edge: 30,
        isFavorite: isFavorite,
        likeAction: {
            isFavorite = true
        }, unLikeAction: {
            isFavorite = false
        }
    )
}
