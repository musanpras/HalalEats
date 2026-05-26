//
//  FirstScreen.swift
//  Academy Eats
//
//  Created by Muhammad Sandy Prastyo on 11/03/26.
//

import SwiftUI

struct FirstScreen: View {
    var body: some View {
        NavigationStack {
            List {
                ForEach(0..<5, id: \.self) { _ in
                    CardItem()
                }
            }
            
            .listRowSpacing(10)
            .navigationTitle("Academy Eats")
//                        .navigationBarTitleDisplayMode(.inline)
            .scrollContentBackground(.hidden)
        }
    }
}

struct CardItem: View {
    var body: some View {
        HStack {
            Image("sarimande")
                .resizable()
                .frame(width: 80, height: 80)
                .scaledToFit()
                .imageScale(.large)
                .clipped()
                .shadow(radius: 10)
                .foregroundStyle(.tint)
            VStack{
                Text("Sarimande")
                Text("8 min walk")
            }
            Spacer()
            HStack{
                Text("View")
                Image(systemName: "chevron.right")
            }
        }
        .padding()
    }
}
#Preview {
    FirstScreen()
}

