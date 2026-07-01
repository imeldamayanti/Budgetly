//
//  FoodListView.swift
//  MyBaliApp
//
//  Foods screen: live SwiftData list with add, delete, and edit actions.
//  Phase 5 — connected to FoodViewModel.
//  P9-01: Migrated to List (swipe-delete fix).
//  P9-02: Value-based NavigationLink(value:) + navigationDestination(for:) (tap-nav fix).
//

import SwiftUI
import SwiftData

struct FoodListView: View {
    @Environment(\.modelContext) private var context
    @State private var viewModel: FoodViewModel?
    @State private var showAddSheet = false

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {

                // MARK: Main content
                VStack(alignment: .leading, spacing: 0) {

                    // Page title — centred, mixed weight
                    Text(foodsListTitle())
                        .font(.title)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, DS.Spacing.md)
                        .padding(.bottom, DS.Spacing.md)

                    if let vm = viewModel {
                        if vm.foods.isEmpty {
                            // Empty state
                            Spacer()
                            VStack(spacing: DS.Spacing.sm) {
                                Image(systemName: "fork.knife")
                                    .font(.system(size: 48))
                                    .foregroundColor(.textTertiary)
                                Text("No foods yet")
                                    .font(.headline)
                                    .foregroundColor(.textSecondary)
                                Text("Tap + to add your first food")
                                    .font(.caption)
                                    .foregroundColor(.textTertiary)
                            }
                            .frame(maxWidth: .infinity)
                            Spacer()
                        } else {
                            List {
                                ForEach(vm.foods) { food in
                                    NavigationLink(value: food) {
                                        FoodRow(
                                            name: food.name,
                                            price: food.price,
                                            description: food.foodDescription,
                                            imageData: food.image
                                        )
                                    }
                                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                        Button(role: .destructive) {
                                            vm.deleteFood(food)
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
                                    .listRowBackground(Color.appBackground)
                                    .listRowInsets(EdgeInsets(
                                        top: 0, leading: DS.Spacing.xl,
                                        bottom: 0, trailing: DS.Spacing.xl
                                    ))
                                    .listRowSeparatorTint(Color(.systemGray5))
                                }
                                // Bottom spacer row so FAB doesn't cover last item
                                Color.clear
                                    .frame(height: 88)
                                    .listRowBackground(Color.appBackground)
                                    .listRowSeparator(.hidden)
                            }
                            .listStyle(.plain)
                            .background(Color.appBackground)
                            .scrollContentBackground(.hidden)
                            .navigationDestination(for: Food.self) { food in
                                FoodDetailView(food: food) { name, price, desc, img, images in
                                    vm.updateFood(food, name: name, price: price,
                                                  description: desc, image: img, images: images)
                                }
                            }
                        }
                    } else {
                        Spacer()
                        ProgressView()
                            .frame(maxWidth: .infinity)
                        Spacer()
                    }
                }
                .background(Color.appBackground.ignoresSafeArea())

                // MARK: FAB overlay
                FloatingAddButton {
                    showAddSheet = true
                }
                .padding(.trailing, DS.Spacing.xl)
                .padding(.bottom, DS.Spacing.xl)
            }
        }
        .onAppear {
            if viewModel == nil {
                viewModel = FoodViewModel(context: context)
            }
            viewModel?.loadFoods()
        }
        .sheet(isPresented: $showAddSheet) {
            AddFoodView { name, price, description, imageData, images in
                viewModel?.addFood(name: name, price: price,
                                   description: description, image: imageData, images: images)
            }
        }
    }
}

// MARK: - Helpers

/// Builds the "Foods List 👀" title as an AttributedString with mixed foreground colours.
private func foodsListTitle() -> AttributedString {
    var foods = AttributedString("Foods ")
    foods.foregroundColor = .textPrimary
    foods.font = .title.bold()

    var list = AttributedString("List")
    list.foregroundColor = .primaryGreen
    list.font = .title.bold()

    var emoji = AttributedString(" 👀")
    emoji.font = .title

    return foods + list + emoji
}

#Preview {
    FoodListView()
        .modelContainer(for: Food.self, inMemory: true)
}
