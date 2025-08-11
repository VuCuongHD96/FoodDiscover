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

struct SegmentedPicker<SelectionValue, Content>: View where SelectionValue: Hashable, Content: View {
    
    @Namespace private var pickerTransition
    @Binding var selection: SelectionValue?
    let items: [SelectionValue]
    private var selectionColor: Color = .blue
    private var content: (SelectionValue) -> Content
    
    init(
        selection: Binding<SelectionValue?>,
        items: [SelectionValue],
        selectionColor: Color = .blue,
        @ViewBuilder content: @escaping (SelectionValue) -> Content
    ) {
        _selection = selection
        self.items = items
        self.selectionColor = selectionColor
        self.content = content
    }
    
    init(
        selection: Binding<SelectionValue>,
        items: [SelectionValue],
        selectionColor: Color = .blue,
        @ViewBuilder content: @escaping (SelectionValue) -> Content
    ) {
        _selection = Binding<SelectionValue?>(selection)
        self.items = items
        self.selectionColor = selectionColor
        self.content = content
    }
    
    var body: some View {
        ScrollViewReader { proxy in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(items, id:\.self) { item in
                        let selected = selection == item
                        itemPicker(selected: selected, item: item)
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    selection = item
                                }
                            }
                            .onChange(of: selection) {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    proxy.scrollTo(selection)
                                }
                            }
                    }
                    .onAppear {
                        if selection == nil, let first = items.first {
                            selection = first
                        }
                    }
                }
                .padding(.horizontal)
                .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
    
    private func itemPicker(selected: Bool, item: SelectionValue) -> some View {
        ZStack {
            Capsule()
                .foregroundStyle(selected ? selectionColor : .clear)
                .animationEffect(isSelected: selected, id: "picker", in: pickerTransition)
            
            content(item).id(item)
                .pickerTextStyle(isSelected: selected)
        }
    }
}

#Preview {
    
    @Previewable
    @State var datas = [
        "Atomic Habits",
        "Start With Why",
        "Think Like A Monk",
        "Limitless"
    ]
    
    @Previewable
    @State var selectedData: String?
    
    SegmentedPicker(
        selection: $selectedData,
        items: datas,
        selectionColor: .cyan
    ) { book in
        Text(book)
    }
}
