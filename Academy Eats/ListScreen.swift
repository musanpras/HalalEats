//
//  ListScreen.swift
//  Academy Eats
//
//  Created by Muhammad Sandy Prastyo on 11/03/26.
//

import SwiftUI

struct ListScreen: View {
    @State private var searchValue: String = ""
    @State private var categoriesValue: String = "All"
    @State private var categories: [String] = ["All"] + restaurant.map{$0.categories}
    
    init(searchValue: String, categoriesValue: String, restauranList: [RestaurantElement]) {
        self.searchValue = searchValue
        self.categoriesValue = categoriesValue
    }
    
    var restauranList: [RestaurantElement] {
            if searchValue.isEmpty && categoriesValue == "All" {
                return restaurant
            } else if searchValue.isEmpty  {
                return restaurant.filter { ($0.categories.lowercased() == categoriesValue.lowercased()) }
            } else {
                return restaurant.filter { $0.name.lowercased().contains(searchValue.lowercased()) && ($0.categories.lowercased() == categoriesValue.lowercased()) }
            }
        }
    
    var body: some View {
        NavigationStack {
            ZStack{
                VStack{
                    Rectangle()
                        .fill(Color(.third))
                        .frame(width: .infinity, height: 300)
                        .cornerRadius(40)
                    
                    Spacer()
                }
                .ignoresSafeArea(edges: .top)
                VStack{
                    Text("Halal Food Gallery")
                        .foregroundStyle(.fourth)
                        .font(.largeTitle)
                        .bold()
                        .padding(.top)
                    CustomSearchBar(searchText: $searchValue)
                    BadgeFilter(categoriesValue: $categoriesValue, category: categories)
                    ScrollView {
                        LazyVStack{
                            ForEach(restauranList, id: \.id){ data in
                                CardItemRestaurant(data: data) }
                        }
                    }
                
                    
                }
            }
        }
    }
}

struct CustomSearchBar: View {
    @Binding var searchText: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.primary)
                .padding(.leading, 4)
            
            TextField("Search...", text: $searchText)
                .textInputAutocapitalization(.never)
                .foregroundStyle(.primary)
                .padding(4)
            
            Image(systemName: "mic.fill")
                .foregroundColor(.primary)
                .padding(.trailing, 4)
            
        }
        .padding(4)
        .background(Color(.fourth).opacity(0.6))
        .cornerRadius(20)
        .padding(.horizontal)
    }
}


struct BadgeFilter: View {
    @Binding var categoriesValue: String
    var category: [String]
    
    var body: some View {
        ScrollView(.horizontal){
            LazyHStack{
//                BadgeItem(name: "All",fgColor: .fourth , bgColor: Color(.primary)){
//                    categoriesValue = ""
//                }
//                BadgeItem(name: "Saved", bgColor: Color(.fourth)) {
//                    categoriesValue = "Saved"
//                }
                ForEach(category, id: \.self){ data in
                    BadgeItem(
                        name: data,
                        fgColor: categoriesValue == data ? .fourth : .primary,
                        bgColor: categoriesValue == data ? Color(.primary) : Color(.fourth)
                        
                    ){
                        categoriesValue = data
                    }
                }
                
            }
        }
        .frame(width: .infinity, height: 50)
        .padding(.leading, 16)
        .padding(.top, 8)
        .padding(.bottom, 8)
        
    }
}

struct BadgeItem: View {
    let name: String
    var fgColor: Color = .primary
    let bgColor: Color
    let onClick: () -> Void
    var body: some View {
        Button (action: onClick) {
            Text(name)
                .font(.caption)
                .foregroundColor(fgColor)
                .padding()
                .background(bgColor)
                .cornerRadius(16)
        }

    }
}

struct CardItemRestaurant: View {
    var data: RestaurantElement
    var body: some View {
        NavigationLink(destination: DetailScreen(data: data)){
            ZStack{
                Image(data.image)
                    .resizable()
                    .frame(height: 200)
                    .scaledToFit()
                    .cornerRadius(10)
                Rectangle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.white.opacity(0.2), Color.black.opacity(0.9)]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(height: 200)
                    .cornerRadius(10)
                    .shadow(radius: 10)
                
                VStack {
                    HStack{
                        Spacer()
                        
//                        Button(action: {
//                            
//                        }, label: {
//                            Image(systemName: data.isSaved ? "heart.fill" : "heart")
//                                .foregroundColor(.red)
//                                .font(.title)
//                                .padding(8)
//                        }).background(.fourth).cornerRadius(50).padding()
                    }
                    Spacer()
                    HStack{
                        VStack(alignment: .leading){
                            Spacer()
                            Text(data.name)
                                .font(.title)
                                .bold()
                                .foregroundColor(.fourth)
                            HStack {
                                Image(systemName: "clock")
                                    .font(.caption)
                                    .foregroundColor(.fourth)
                                Text(data.operationalTime)
                                    .font(.caption)
                                    .foregroundColor(.fourth)
                            }
                        }
                        Spacer()
                        VStack{
                            Spacer()
                            Text(data.price)
                                .font(.default)
                                .bold()
                                .foregroundColor(.orange)
                        }
                        
                    }
                    .padding()
                }
                .frame(height: 200)
                
            }
            .padding(.horizontal)
        }
        
        
    }
}



#Preview {
    ListScreen(searchValue: "", categoriesValue: "", restauranList: restaurant)
}
