//
//  SecondScreen.swift
//  Academy Eats
//
//  Created by Muhammad Sandy Prastyo on 11/03/26.
//

import SwiftUI

struct SecondScreen: View {
    var body: some View {
        NavigationStack {
            List {
                ForEach(0..<5, id: \.self) { _ in
                    CardItem()
                }
            }
            
            .listRowSpacing(10)
            .navigationTitle("Academy Eats")
            .toolbar{EditButton()}
            .scrollContentBackground(.hidden)
             .background(Color.pink)
        }
    }
}

#Preview {
    ContentView()
}

