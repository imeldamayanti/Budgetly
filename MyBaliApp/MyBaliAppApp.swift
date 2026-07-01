//
//  MyBaliAppApp.swift
//  MyBaliApp
//
//  Created by Ivan on 03/03/26.
//

import SwiftUI
import SwiftData

@main
struct MyBaliAppApp: App {

    let container: ModelContainer

    init() {
        do {
            container = try ModelContainer(for: Food.self, MealPlan.self, PlannedFood.self)
            let repo = FoodRepository(context: container.mainContext)
            try repo.seedIfNeeded()
        } catch {
            fatalError("Failed to initialise SwiftData container: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }
}
