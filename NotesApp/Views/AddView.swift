//
//  AddView.swift
//  NotesApp
//
//  Created by Arjun Shenoy on 09/12/25.
//

internal import SwiftUI
import UIKit

struct AddView: View {
    
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var listViewModel: ListViewModel
    @State var textFieldText: String = ""
    
    @State var alertTitle: String = ""
    @State var showAlert: Bool = false
    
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
                    .background(Color(UIColor.secondarySystemBackground))
                
                Button(action: saveButtonPressed, label: {
                    Text("Save".uppercased())
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .fill(Color.black)
                        )
                })
            }
            .padding(16)
        }
        .navigationTitle("Add Note🖊️")
        .alert(isPresented: $showAlert, content: getAlert)
    }
    
    func saveButtonPressed(){
        if isTextAppropriate() {
            listViewModel.addItem(title: textFieldText)
            presentationMode.wrappedValue.dismiss()
        }
    }
    
    func isTextAppropriate() -> Bool{
        if textFieldText.count < 3{
            alertTitle = "Your Note should be atleast 3 characters long"
            showAlert.toggle()
            return false
        }
        return true
    }
    
    func getAlert() -> Alert {
        return Alert(title: Text(alertTitle))
    }
}

#Preview {
    NavigationView {
        AddView()
            .preferredColorScheme(.light)
    }
    .environmentObject(ListViewModel())
}
