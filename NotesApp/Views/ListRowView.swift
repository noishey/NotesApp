//
//  ListRowView.swift
//  NotesApp
//
//  Created by Arjun Shenoy on 09/12/25.
//

import SwiftUI

struct ListRowView: View {
    let title: String
    var isCompleted: Bool = false

    var body: some View {
        HStack {
            Image(systemName: isCompleted ? "checkmark.circle" : "circle")
            Text(title)
            Spacer()
        }
    }
}

#Preview {
    ListRowView(title: "This is the first item")
}
