//
//  Academy_EatsApp.swift
//  Academy Eats
//
//  Created by Muhammad Sandy Prastyo on 11/03/26.
//

import SwiftUI

@main
struct Academy_EatsApp: App {
    
    
    var body: some Scene {
        WindowGroup {
            ListScreen(searchValue: "", categoriesValue: "", restauranList: restaurant)
        }
    }
}

