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

struct CountryListView: View {
    
    typealias CountryHandler = (CountryItem) -> Void
    
    let countrySelected: CountryHandler?
    
    @State private var countryList: [CountryItem] = [
        CountryItem(name: "All", isSelected: true),
        CountryItem(name: "Vietnamese"),
        CountryItem(name: "Italian"),
        CountryItem(name: "Japanese"),
        CountryItem(name: "Korean"),
        CountryItem(name: "American"),
        CountryItem(name: "Thai")
    ]
    @State private var indexSelected = 0
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(countryList.indices, id: \.self) { index in
                    countryItemView(country: countryList[index])
                        .onTapGesture {
                            indexSelected = index
                        }
                }
            }
            .padding(.horizontal)
        }
        .onChange(of: indexSelected) { oldValue, newValue in
            countryList[oldValue].isSelected = false
            countryList[newValue].isSelected = true
            countrySelected?(countryList[newValue])
        }
        .onAppear {
            indexSelected = 0
            countrySelected?(countryList[indexSelected])
        }
    }
    
    private func countryItemView(country: CountryItem) -> some View {
        HStack {
            Image(country.name)
                .resizable()
                .frame(width: 20, height: 20)
            Text(country.name)
                .foregroundStyle(country.isSelected ? .white : .pink)
                .font(.title3)
                .fontWeight(.semibold)
        }
        .padding(8)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(country.isSelected ? .pink : .clear)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(.pink, lineWidth: 2)
        }
    }
}

#Preview {
    CountryListView { country in
        
    }
}
