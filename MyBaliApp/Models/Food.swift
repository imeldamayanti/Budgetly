//
//  Food.swift
//  Budgetly
//
//  SwiftData model for a food item.
//  P9-03: Added createdAt for newest-first sort (Issue 010).
//

import Foundation
import SwiftData

@Model
final class Food {
    @Attribute(.unique) var id: UUID
    var name: String
    var price: Double
    var foodDescription: String?
    @Attribute(.externalStorage) var image: Data?
    /// Additional images. Kept separate from `image` to preserve backward compatibility.
    var images: [Data] = []
    var createdAt: Date

    init(
        id: UUID = UUID(),
        name: String,
        price: Double,
        foodDescription: String? = nil,
        image: Data? = nil,
        images: [Data] = [],
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.price = price
        self.foodDescription = foodDescription
        self.image = image
        self.images = images
        self.createdAt = createdAt
    }
}
