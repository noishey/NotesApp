//
//  AddView.swift
//  NotesApp
//
//  Created by Arjun Shenoy on 09/12/25.
//

import SwiftUI

struct AddView: View {
    @State var textFieldText: String = ""
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                TextField("Add Note Here..", text: $textFieldText, prompt: Text("Add Note Here.."))
                    .textFieldStyle(.plain)
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color(.secondarySystemBackground))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(Color(.separator), lineWidth: 1)
                    )
                    .foregroundStyle(.primary)
                    .tint(.accentColor)
                    .submitLabel(.done)
                
                Button(action: {
                    // save action
                }) {
                    Text("Save".uppercased())
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .fill(Color.black)
                        )
                }
            }
            .padding(16)
        }
        .navigationTitle("Add Note🖊️")
    }
}

#Preview {
    NavigationView {
        AddView()
            .preferredColorScheme(.light)
    }
}
