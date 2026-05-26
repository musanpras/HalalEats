//
//  Data.swift
//  Academy Eats
//
//  Created by Muhammad Sandy Prastyo on 12/03/26.
//
import Foundation
// MARK: - RestaurantElement
struct RestaurantElement: Identifiable, Codable {
    var id = UUID()
    let name, price, description, operationalTime: String
    let isSaved: Bool
    let categories, latitude, longtitude, image: String
}

let restaurant = [
    RestaurantElement(name: "Warung damar", price: "Rp 15k - Rp 25k", description: "chosen language to parse the sample data", operationalTime: "10am - 10pm", isSaved: false, categories: "Breakfast", latitude: "-8.728017540116557", longtitude: "115.1694723668067", image: "sarimande"),
    RestaurantElement(name: "Sunda Kelapa", price: "Rp 15k - Rp 25k", description: "chosen language to parse the sample data", operationalTime: "10am - 10pm", isSaved: false, categories: "Dinner", latitude: "-8.728017540116557", longtitude: "115.1694723668067", image: "sarimande"),
    RestaurantElement(name: "Mie Gacoan", price: "Rp 10k - Rp 40k", description: "chosen language to parse the sample data", operationalTime: "10am - 10pm", isSaved: true, categories: "Brunch", latitude: "-8.730740917851492", longtitude: "115.17751358383784", image: "sarimande")
]

