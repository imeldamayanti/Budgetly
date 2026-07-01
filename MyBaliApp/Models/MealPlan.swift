//
//  MealPlan.swift
//  Budgetly
//
//  SwiftData model for a generated meal plan.
//

import Foundation
import SwiftData

@Model
final class MealPlan {
    @Attribute(.unique) var id: UUID
    var budget: Double
    var mealsPerDay: Int
    var weeklyTotal: Double
    @Relationship(deleteRule: .cascade) var plannedFoods: [PlannedFood]

    init(
        id: UUID = UUID(),
        budget: Double,
        mealsPerDay: Int,
        weeklyTotal: Double = 0,
        plannedFoods: [PlannedFood] = []
    ) {
        self.id = id
        self.budget = budget
        self.mealsPerDay = mealsPerDay
        self.weeklyTotal = weeklyTotal
        self.plannedFoods = plannedFoods
    }
}
