//
//  FoodRepository.swift
//  MyBaliApp
//
//  Data-access layer for Food CRUD using SwiftData.
//  ModelContext is injected at init — no direct environment dependency.
//

import Foundation
import SwiftData

final class FoodRepository {

    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    // MARK: - Fetch

    /// Returns all Food items sorted by createdAt descending (newest first).
    func fetch() throws -> [Food] {
        let descriptor = FetchDescriptor<Food>(
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        return try context.fetch(descriptor)
    }

    // MARK: - Add

    /// Inserts a new Food into the context and saves.
    func add(
        name: String,
        price: Double,
        description: String? = nil,
        image: Data? = nil,
        images: [Data] = []
    ) throws {
        let food = Food(name: name, price: price, foodDescription: description, image: image, images: images)
        context.insert(food)
        try context.save()
    }

    // MARK: - Update

    /// Mutates an existing Food's properties and saves.
    func update(
        _ food: Food,
        name: String,
        price: Double,
        description: String?,
        image: Data?,
        images: [Data] = []
    ) throws {
        food.name = name
        food.price = price
        food.foodDescription = description
        food.image = image
        food.images = images
        try context.save()
    }

    // MARK: - Delete

    /// Deletes a Food from the context and saves.
    func delete(_ food: Food) throws {
        context.delete(food)
        try context.save()
    }

    // MARK: - Seed

    /// Inserts the default food catalogue on first launch (when the store is empty).
    /// Safe to call on every launch — does nothing if any Food already exists.
    func seedIfNeeded() throws {
        let existing = try fetch()
        guard existing.isEmpty else { return }

        for entry in SeedData.foods {
            let food = Food(
                name: entry.name,
                price: entry.price,
                foodDescription: entry.description,
                image: nil
            )
            context.insert(food)
        }
        try context.save()
    }
}
