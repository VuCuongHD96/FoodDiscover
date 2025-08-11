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

struct FavoriteButtonModifier: ViewModifier {
    
    let edge: CGFloat
    let padding: CGFloat
    let isFavorite: Bool
    let likeAction: VoidHandler?
    let unLikeAction: VoidHandler?
    
    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottomTrailing) {
                FavoriteButton(
                    edge: edge,
                    isFavorite: isFavorite,
                    likeAction: likeAction,
                    unLikeAction: unLikeAction
                )
                .padding(padding)
            }
    }
}

extension View {
    
    func setupFavoriteButton(
        edge: CGFloat,
        padding: CGFloat,
        isFavorite: Bool,
        likeAction: VoidHandler?,
        unLikeAction: VoidHandler?
    ) -> some View {
        modifier(
            FavoriteButtonModifier(
                edge: edge,
                padding: padding,
                isFavorite: isFavorite,
                likeAction: likeAction,
                unLikeAction: unLikeAction
            )
        )
    }
}
