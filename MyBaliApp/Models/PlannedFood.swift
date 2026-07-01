//
//  PlannedFood.swift
//  Budgetly
//
//  SwiftData model for a single food assignment in a meal plan.
//

import Foundation
import SwiftData

@Model
final class PlannedFood {
    @Attribute(.unique) var id: UUID
    var day: String
    var foodId: UUID

    init(
        id: UUID = UUID(),
        day: String,
        foodId: UUID
    ) {
        self.id = id
        self.day = day
        self.foodId = foodId
    }
}
