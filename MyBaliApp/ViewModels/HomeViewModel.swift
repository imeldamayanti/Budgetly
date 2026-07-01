//
//  HomeViewModel.swift
//  MyBaliApp
//
//  ViewModel for HomeView — manages budget input, meals-per-day,
//  plan generation trigger, weekly summary state, and persistence.
//

import Foundation
import SwiftData
import Observation

@Observable
final class HomeViewModel {

    // MARK: - Input State

    /// Display-formatted budget string shown in the TextField (e.g. "10.000").
    var budgetText: String = ""
    /// Parsed numeric value derived from budgetText — used for validation and plan generation.
    var budgetRaw: Double? = nil
    var mealsPerDay: String = ""

    // MARK: - Output State

    var currentPlan: GeneratedPlan? = nil
    var isLoading: Bool = false
    var errorMessage: String? = nil

    // MARK: - Dependencies

    private let planner = MealPlannerService()
    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    // MARK: - Computed

    var mealsPerDayInt: Int? { Int(mealsPerDay) }

    var isInputValid: Bool {
        budgetRaw != nil && (budgetRaw ?? 0) > 0 &&
        mealsPerDayInt != nil && (mealsPerDayInt ?? 0) > 0
    }

    // MARK: - Actions

    /// Fetch foods from SwiftData, run the planner, expose result.
    func generatePlan() {
        guard let budget = budgetRaw, let meals = mealsPerDayInt else {
            errorMessage = "Please enter a valid budget and number of meals per day."
            return
        }

        isLoading = true
        errorMessage = nil

        do {
            let repo = FoodRepository(context: context)
            let foods = try repo.fetch()

            if let plan = planner.generate(budget: budget, mealsPerDay: meals, foods: foods) {
                currentPlan = plan
            } else {
                // Delete any persisted plan so stale data does not reappear after relaunch.
                let descriptor = FetchDescriptor<MealPlan>()
                if let existing = try? context.fetch(descriptor) {
                    existing.forEach { context.delete($0) }
                }
                try? context.save()
                currentPlan = nil
                if foods.isEmpty {
                    errorMessage = "Add some foods first before generating a plan."
                } else {
                    let cheapestPrice = foods.map { $0.price }.min() ?? 0
                    let daysAffordable = cheapestPrice > 0
                        ? Int(budget / (cheapestPrice * Double(meals)))
                        : 0
                    let neededForWeek = cheapestPrice * Double(meals) * 7
                    let neededStr = HomeViewModel.applyDotFormat(to: String(Int(neededForWeek)))
                    if daysAffordable >= 1 {
                        errorMessage = "Budget covers \(daysAffordable) day(s). Try Rp \(neededStr) for a full week."
                    } else {
                        errorMessage = "Budget too low. You need at least Rp \(neededStr) for a week."
                    }
                }
            }
        } catch {
            errorMessage = "Failed to load foods: \(error.localizedDescription)"
        }

        isLoading = false
    }

    // MARK: - P6-04: Persist last plan to SwiftData

    /// Saves the current plan to SwiftData (replaces previous saved plan).
    func saveCurrentPlan() {
        guard let plan = currentPlan else { return }

        // Delete any previously saved plans (cascade deletes their PlannedFoods)
        let descriptor = FetchDescriptor<MealPlan>()
        if let existing = try? context.fetch(descriptor) {
            existing.forEach { context.delete($0) }
        }

        // Build PlannedFood entries and attach to the MealPlan via the relationship.
        // SwiftData cascade-inserts children — do NOT insert them separately.
        let plannedFoods = plan.meals.map { meal in
            PlannedFood(day: meal.day, foodId: meal.food.id)
        }

        let mealPlan = MealPlan(
            budget: plan.budget,
            mealsPerDay: plan.mealsPerDay,
            weeklyTotal: plan.weeklyTotal,
            plannedFoods: plannedFoods
        )
        context.insert(mealPlan)
        try? context.save()
    }

    /// Loads the last saved plan from SwiftData and reconstructs a GeneratedPlan.
    func loadLastPlan() {
        guard currentPlan == nil else { return }

        // Only one plan is ever stored (delete-all precedes every save),
        // so no meaningful sort is needed. Fetch without sort for clarity.
        let planDescriptor = FetchDescriptor<MealPlan>()
        guard let savedPlan = (try? context.fetch(planDescriptor))?.first else { return }

        let foodDescriptor = FetchDescriptor<Food>()
        guard let allFoods = try? context.fetch(foodDescriptor) else { return }

        let foodById = Dictionary(uniqueKeysWithValues: allFoods.map { ($0.id, $0) })

        let meals: [PlannedMeal] = savedPlan.plannedFoods.compactMap { pf in
            guard let food = foodById[pf.foodId] else { return nil }
            return PlannedMeal(id: pf.id, day: pf.day, food: food)
        }

        guard !meals.isEmpty else { return }

        currentPlan = GeneratedPlan(
            budget: savedPlan.budget,
            mealsPerDay: savedPlan.mealsPerDay,
            meals: meals,
            weeklyTotal: savedPlan.weeklyTotal
        )
        let rawDigits = String(Int(savedPlan.budget))
        budgetRaw = savedPlan.budget
        budgetText = HomeViewModel.applyDotFormat(to: rawDigits)
        mealsPerDay = String(savedPlan.mealsPerDay)
    }

    // MARK: - Helpers

    /// Formats a raw digit string with Indonesian dot thousands separators.
    /// "15000" → "15.000", "1000000" → "1.000.000", "" → "".
    static func applyDotFormat(to digits: String) -> String {
        guard !digits.isEmpty else { return "" }
        var result = ""
        for (i, c) in digits.reversed().enumerated() {
            if i > 0 && i % 3 == 0 { result = "." + result }
            result = String(c) + result
        }
        return result
    }
}
