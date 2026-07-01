//
//  ContentView.swift
//  MyBaliApp
//
//  Created by Ivan on 03/03/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home",  systemImage: "house")
                }

            FoodListView()
                .tabItem {
                    Label("Foods", systemImage: "fork.knife")
                }
        }
        .tint(.primaryGreen)
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Food.self, MealPlan.self, PlannedFood.self], inMemory: true)
}
