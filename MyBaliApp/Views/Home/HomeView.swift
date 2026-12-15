//
//  HomeView.swift
//  MyBaliApp
//
//  Home screen: budget input, meals-per-day, generate plan, weekly summary.
//  Phase 6 — fully connected to HomeViewModel + SwiftData persistence.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var context
    @State private var viewModel: HomeViewModel?

    var body: some View {
        Group {
            if let vm = viewModel {
                HomeContentView(vm: vm)
            } else {
                Color.appBackground.ignoresSafeArea()
            }
        }
        .onAppear {
            if viewModel == nil {
                let vm = HomeViewModel(context: context)
                viewModel = vm
                vm.loadLastPlan()
            }
        }
    }
}

// MARK: - Content (separated so vm is non-optional throughout)

private struct HomeContentView: View {
    @Bindable var vm: HomeViewModel
    @FocusState private var budgetFocused: Bool
    @FocusState private var mealsFocused: Bool

    /// Binding that applies dot-format inline on every keystroke.
    /// Strips non-digits, reformats, and stores the parsed Double in vm.budgetRaw.
    private var budgetBinding: Binding<String> {
        Binding(
            get: { vm.budgetText },
            set: { newValue in
                let digits = newValue.filter { $0.isNumber }
                vm.budgetRaw = digits.isEmpty ? nil : Double(digits)
                vm.budgetText = HomeViewModel.applyDotFormat(to: digits)
            }
        )
    }

    var body: some View {
        // Accessing budgetText here forces @Observable to register it as a dependency.
        // Binding.get is called lazily by the TextField renderer (outside body), so
        // without this touch the view never re-renders on keystroke.
        let _ = vm.budgetText
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: DS.Spacing.xl) {

                // MARK: Header
                HeaderView()

                // MARK: Inputs
                HStack(spacing: DS.Spacing.sm) {
                    InputFieldView(
                        label: "Your Budget",
                        placeholder: "Ex. 300",
                        text: budgetBinding,
                        keyboardType: .numberPad,
                        isFocused: $budgetFocused
                    )
                    InputFieldView(
                        label: "Meals per Day",
                        placeholder: "Ex. 2",
                        text: $vm.mealsPerDay,
                        keyboardType: .numberPad,
                        isFocused: $mealsFocused
                    )
                }

                // MARK: Error / empty state card
                if let error = vm.errorMessage, vm.currentPlan == nil {
                    HStack(spacing: DS.Spacing.sm) {
                        Image(systemName: "exclamationmark.circle")
                            .font(.title3)
                            .foregroundColor(.primaryGreen)
                        Text(error)
                            .font(.subheadline)
                            .foregroundColor(.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(DS.Spacing.md)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                            .fill(Color.primarySurface)
                    )
                    .transition(.opacity)
                }

                // MARK: CTA Button
                GenerateButton(
                    title: vm.isLoading ? "Generating…" : (vm.currentPlan != nil ? "Re-generate Plan" : "Make a Plan")
                ) {
                    vm.generatePlan()
                    if vm.currentPlan != nil {
                        vm.saveCurrentPlan()
                    }
                }
                .disabled(vm.isLoading || !vm.isInputValid)

                // MARK: Plan Section
                if let plan = vm.currentPlan {
                    VStack(alignment: .leading, spacing: 0) {
                        WeeklySummaryRow(total: plan.weeklyTotal)

                        Divider()
                            .overlay(Color.primaryLight)

                        LazyVStack(alignment: .leading, spacing: 0) {
                            ForEach(plan.byDay, id: \.day) { dayGroup in
                                // Day header
                                Text(dayGroup.day)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.textSecondary)
                                    .padding(.top, DS.Spacing.md)
                                    .padding(.bottom, DS.Spacing.xs)

                                // Meal rows
                                ForEach(Array(dayGroup.meals.enumerated()), id: \.element.id) { idx, meal in
                                    MealRow(
                                        name: meal.food.name,
                                        price: meal.food.price,
                                        description: meal.food.foodDescription,
                                        imageData: meal.food.image,
                                        showDivider: idx < dayGroup.meals.count - 1
                                    )
                                }
                            }
                        }
                        .padding(.bottom, DS.Spacing.xxl)
                    }
                    .transition(.opacity)
                }

                Spacer(minLength: DS.Spacing.xxl)
            }
            .padding(.horizontal, DS.Spacing.xl)
            .padding(.top, DS.Spacing.lg)
        }
        .background(Color.appBackground.ignoresSafeArea())
        .scrollDismissesKeyboard(.interactively)
        .onTapGesture {
            budgetFocused = false
            mealsFocused = false
        }
    }
}

#Preview {
    HomeView()
        .modelContainer(for: [Food.self, MealPlan.self, PlannedFood.self], inMemory: true)
}
