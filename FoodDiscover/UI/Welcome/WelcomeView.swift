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

struct WelcomeView: View {
    
    @State private var isShowTabbar: Bool = false
    @State private var isShowAuthorInfo: Bool = false
    @State private var showInfoView: Bool = false
    @State private var showFeatureView: Bool = false
    @State private var showButtons: Bool = false
    @State private var showInfoIcon: Bool = false
    
    var body: some View {
        VStack {
            inforView
                .opacity(showInfoView ? 1 : 0)
                .offset(y: showInfoView ? 0 : 20)
            featureView
                .padding(.top, 60)
                .opacity(showFeatureView ? 1 : 0)
                .offset(y: showFeatureView ? 0 : 20)
            buttons
                .padding(.top, 60)
                .opacity(showButtons ? 1 : 0)
                .offset(y: showButtons ? 0 : 20)
        }
        .overlay(alignment: .topLeading) {
            infoIcon
                .opacity(showInfoIcon ? 1 : 0)
                .offset(y: showInfoIcon ? 0 : 20)
        }
        .padding()
        .fullScreenCover(isPresented: $isShowTabbar) {
            Tabbar()
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 0.5).delay(0.2)) {
                showInfoView = true
            }
            withAnimation(.easeInOut(duration: 0.5).delay(0.4)) {
                showFeatureView = true
            }
            withAnimation(.easeInOut(duration: 0.5).delay(0.6)) {
                showButtons = true
            }
            withAnimation(.easeInOut(duration: 0.5).delay(0.8)) {
                showInfoIcon = true
            }
        }
    }
    
    private var infoIcon: some View {
        Image(systemName: "info.square.fill")
            .resizable()
            .frame(width: 30, height: 30)
            .onTapGesture {
                isShowAuthorInfo.toggle()
            }
            .popover(
                isPresented: $isShowAuthorInfo,
                attachmentAnchor: .point(.center),
                content: {
                    authorInfoView
                }
            )
    }
    
    private var authorInfoView: some View {
        VStack(alignment: .leading) {
            Text("Name: Nguyễn Quốc Trung")
            Text("ID: S3929342")
            Text("Bachelor Of Information Technology")
        }
        .fontWeight(.semibold)
        .padding(8)
        .presentationCompactAdaptation(.popover)
    }
    
    private var inforView: some View {
        VStack {
            Image("salad")
                .background(Color(.white))
                .padding()
                .clipShape(.circle)
            Text("Food Discover")
                .font(.title)
                .fontWeight(.medium)
            
            Text("Discover amazing flavors around you")
        }
    }
    
    private var featureView: some View {
        VStack(spacing: 30) {
            featureRow(feature: .search)
            featureRow(feature: .review)
            featureRow(feature: .location)
        }
    }
    
    private func featureRow(feature: FeatureViewData) -> some View {
        HStack {
            Image(feature.imageName)
                .padding(8)
                .background(.gray.opacity(0.4))
                .clipShape(.buttonBorder)
            VStack(alignment: .leading) {
                Text(feature.title)
                    .fontWeight(.bold)
                Text(feature.description)
                    .font(.subheadline)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
    
    private var buttons: some View {
        VStack {
            Group {
                exploringButton
                browseCategories
            }
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .fontWeight(.bold)
    }
    
    private var exploringButton: some View {
        Text("Start Exploring")
            .font(.title3)
            .foregroundStyle(Color(.systemBackground))
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(Color(.label))
            .onTapGesture {
                isShowTabbar.toggle()
            }
    }
    
    private var browseCategories: some View {
        Text("Browse Categories")
            .font(.title3)
            .frame(height: 50)
            .frame(maxWidth: .infinity)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(.gray, lineWidth: 2)
            )
    }
}

#Preview {
    WelcomeView()
}
