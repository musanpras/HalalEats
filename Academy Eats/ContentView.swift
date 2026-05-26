//
//  ContentView.swift
//  Academy Eats
//
//  Created by Muhammad Sandy Prastyo on 11/03/26.
//

import SwiftUI

struct ContentView: View {
    
    init() {
            // Sets the inactive color to pink
            UITabBar.appearance().unselectedItemTintColor = UIColor(Color.pink)
        }
    
    var body: some View {
        TabView {
            FirstScreen().tabItem{
                Label("list", systemImage: "list.number")
            }
            SecondScreen().tabItem{
                Label("detail", systemImage: "text.page").foregroundStyle(.blue)
            }
        }
        .tint(.red)
    }
}


#Preview {
    ContentView()
}
