//
//  NoItemsView.swift
//  NotesApp
//
//  Created by Arjun Shenoy on 13/12/25.
//

internal import SwiftUI

struct NoItemsView: View {
    
    @State var animate: Bool = false
    
    var body: some View {
        ScrollView{
            VStack(spacing:10) {
                Text("There are no items")
                    .font(.title)
                    .fontWeight(.semibold)
                Text("If you are a productive person, add some notes")
                    .padding(.bottom, 20)
                NavigationLink(
                    destination: AddView(),
                    label: {
                        Text("Add Something ✚")
                            .foregroundColor(.white)
                            .font(.headline)
                            .frame(height: 55)
                            .frame(maxWidth: .infinity)
                            .background(animate ? Color.purple : Color.black)
                            .cornerRadius(10)
                    }
                )
                .padding(.horizontal, 30)
                .shadow(color: animate ? Color.red.opacity(0.7) : Color.black.opacity(0.7),
                        radius: 30,
                        x: 0.0,
                        y: 0.0)
            }
            .frame(maxWidth: 400)
            .multilineTextAlignment(.center)
            .padding(40)
            .onAppear(perform: addAnimation)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    func addAnimation() {
        guard !animate else {return}
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5){
            withAnimation (
                Animation
                    .easeInOut(duration: 2.0)
                    .repeatForever()
            ){
                animate.toggle()
            }
        }
    }
}

#Preview {
    NoItemsView()
}
