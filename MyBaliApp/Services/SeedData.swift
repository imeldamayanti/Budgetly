//
//  SeedData.swift
//  MyBaliApp
//
//  Initial food catalogue — 8 Balinese/Indonesian dishes.
//  No logic. Consumed by FoodRepository.seedIfNeeded() on first launch.
//

import Foundation

enum SeedData {

    struct FoodEntry {
        let name: String
        let price: Double        // in Rp (thousands, e.g. 25000 = Rp 25.000)
        let description: String?
    }

    static let foods: [FoodEntry] = [
        FoodEntry(
            name: "Nasi Goreng",
            price: 25000,
            description: "Indonesian fried rice with egg, vegetables, and kecap manis."
        ),
        FoodEntry(
            name: "Ayam Betutu",
            price: 45000,
            description: "Balinese slow-cooked chicken with rich bumbu genep spice paste."
        ),
        FoodEntry(
            name: "Sate Lilit",
            price: 30000,
            description: "Minced fish or chicken satay wrapped around lemongrass sticks."
        ),
        FoodEntry(
            name: "Gado-Gado",
            price: 20000,
            description: "Steamed vegetables and tofu with a creamy peanut sauce dressing."
        ),
        FoodEntry(
            name: "Babi Guling",
            price: 55000,
            description: "Balinese spit-roasted suckling pig seasoned with turmeric and herbs."
        ),
        FoodEntry(
            name: "Lawar",
            price: 22000,
            description: "Minced meat and vegetables mixed with grated coconut and spices."
        ),
        FoodEntry(
            name: "Mie Goreng",
            price: 20000,
            description: "Stir-fried noodles with egg, vegetables, and sweet soy sauce."
        ),
        FoodEntry(
            name: "Soto Ayam",
            price: 18000,
            description: "Turmeric-based chicken soup with rice noodles, egg, and lime."
        ),
    ]
}
