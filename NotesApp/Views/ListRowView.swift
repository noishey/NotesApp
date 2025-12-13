//
//  ListRowView.swift
//  NotesApp
//
//  Created by Arjun Shenoy on 09/12/25.
//

internal import SwiftUI

struct ListRowView: View {
    let item: ItemModel

    var body: some View {
        HStack {
            Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(item.isCompleted ? .green : .red)
            Text(item.title)
                .strikethrough(item.isCompleted, color: .secondary)
                .foregroundStyle(item.isCompleted ? .secondary : .primary)
            Spacer()
        }
        .contentShape(Rectangle())
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    Group {
        ListRowView(item: ItemModel(title: "First Item", isCompleted: false))
        ListRowView(item: ItemModel(title: "Second Item", isCompleted: true))
    }
}
