//
//  MealPlannerService.swift
//  MyBaliApp
//
//  Pure algorithm service — no SwiftData dependency.
//  Takes a list of Food items and returns a GeneratedPlan value type.
//

import Foundation

// MARK: - Value Types

/// A single meal slot in the generated plan.
struct PlannedMeal: Identifiable {
    let id: UUID
    let day: String
    let food: Food
}

/// The full weekly plan returned by MealPlannerService.
struct GeneratedPlan {
    let budget: Double
    let mealsPerDay: Int
    let meals: [PlannedMeal]      // flat list, 7 × mealsPerDay entries
    let weeklyTotal: Double

    /// Meals grouped by day in calendar order.
    var byDay: [(day: String, meals: [PlannedMeal])] {
        let order = ["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"]
        return order.compactMap { day in
            let dayMeals = meals.filter { $0.day == day }
            return dayMeals.isEmpty ? nil : (day: day, meals: dayMeals)
        }
    }
}

// MARK: - Service

final class MealPlannerService {

    /// Generates a weekly plan from available foods.
    ///
    /// Algorithm (per PRD):
    /// 1. totalMeals = mealsPerDay × 7
    /// 2. maxMealCost = budget / totalMeals
    /// 3. filter foods where price ≤ maxMealCost
    /// 4. randomly assign a food to each meal slot
    /// 5. return GeneratedPlan with weeklyTotal
    ///
    /// - Returns: nil if no foods are affordable within budget.
    func generate(budget: Double, mealsPerDay: Int, foods: [Food]) -> GeneratedPlan? {
        guard budget > 0, mealsPerDay > 0, !foods.isEmpty else { return nil }

        let totalMeals = mealsPerDay * 7
        let maxMealCost = budget / Double(totalMeals)

        let affordable = foods.filter { $0.price <= maxMealCost }
        guard !affordable.isEmpty else { return nil }

        let days = ["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"]
        var meals: [PlannedMeal] = []
        var lastFood: Food? = nil

        for day in days {
            for _ in 0..<mealsPerDay {
                // Exclude the previous meal to avoid consecutive repeats.
                // Falls back to the full list when only one food is affordable.
                let candidates = affordable.count > 1
                    ? affordable.filter { $0.id != lastFood?.id }
                    : affordable
                if let food = candidates.randomElement() {
                    meals.append(PlannedMeal(id: UUID(), day: day, food: food))
                    lastFood = food
                }
            }
        }

        let weeklyTotal = meals.reduce(0) { $0 + $1.food.price }

        return GeneratedPlan(
            budget: budget,
            mealsPerDay: mealsPerDay,
            meals: meals,
            weeklyTotal: weeklyTotal
        )
    }
}
