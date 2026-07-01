//
//  FoodViewModel.swift
//  MyBaliApp
//
//  ViewModel for FoodListView — manages CRUD operations on Food items.
//  Uses FoodRepository for all SwiftData interactions.
//

import Foundation
import SwiftData
import Observation

@Observable
final class FoodViewModel {

    // MARK: - State

    var foods: [Food] = []
    var errorMessage: String? = nil

    // MARK: - Dependencies

    private let repository: FoodRepository

    init(context: ModelContext) {
        self.repository = FoodRepository(context: context)
    }

    // MARK: - P5-01: Fetch

    func loadFoods() {
        do {
            foods = try repository.fetch()
            errorMessage = nil
        } catch {
            errorMessage = "Failed to load foods: \(error.localizedDescription)"
        }
    }

    // MARK: - P5-02: Add

    func addFood(name: String, price: Double, description: String?, image: Data?, images: [Data] = []) {
        do {
            try repository.add(name: name, price: price, description: description, image: image, images: images)
            loadFoods()
        } catch {
            errorMessage = "Failed to add food: \(error.localizedDescription)"
        }
    }

    // MARK: - P5-02: Delete

    func deleteFood(_ food: Food) {
        do {
            try repository.delete(food)
            loadFoods()
        } catch {
            errorMessage = "Failed to delete food: \(error.localizedDescription)"
        }
    }

    // MARK: - P5-04: Update

    func updateFood(_ food: Food, name: String, price: Double, description: String?, image: Data?, images: [Data] = []) {
        do {
            try repository.update(food, name: name, price: price, description: description, image: image, images: images)
            loadFoods()
        } catch {
            errorMessage = "Failed to update food: \(error.localizedDescription)"
        }
    }
}
