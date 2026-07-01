//
//  FoodDetailView.swift
//  MyBaliApp
//
//  Detail screen for a single Food item.
//  Shows a large thumbnail, name, price, description.
//  Toolbar Edit button opens EditFoodView as a sheet.
//  Phase 8 — P8-06 (new) + P8-07 (wired from FoodListView).
//  P11-06: Fullscreen image preview (Issue 019).
//  P11-10: Multi-image carousel (Issue 018, step 4/4).
//

import SwiftUI
import SwiftData

struct FoodDetailView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    let food: Food

    @State private var showEdit = false
    @State private var showFullscreen = false
    @State private var selectedImageIndex: Int = 0

    /// Reload the food list in the parent after an edit saves.
    var onUpdate: ((String, Double, String?, Data?, [Data]) -> Void)? = nil

    /// Unified image list: prefers food.images if non-empty, falls back to food.image.
    private var allImages: [Data] {
        if !food.images.isEmpty { return food.images }
        if let img = food.image { return [img] }
        return []
    }

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: DS.Spacing.xl) {

                // MARK: Image section
                if allImages.isEmpty {
                    // Placeholder — no images on this food
                    FoodThumbnail(imageData: nil, size: 160)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, DS.Spacing.lg)

                } else if allImages.count == 1 {
                    // Single image — centred thumbnail, tappable
                    if let uiImage = UIImage(data: allImages[0]) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 160, height: 160)
                            .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.top, DS.Spacing.lg)
                            .onTapGesture {
                                selectedImageIndex = 0
                                showFullscreen = true
                            }
                    }

                } else {
                    // Carousel — swipe between images, tap any to open fullscreen
                    TabView(selection: $selectedImageIndex) {
                        ForEach(Array(allImages.enumerated()), id: \.offset) { i, data in
                            if let uiImage = UIImage(data: data) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 220)
                                    .clipped()
                                    .contentShape(Rectangle())
                                    .onTapGesture { showFullscreen = true }
                                    .tag(i)
                            }
                        }
                    }
                    .tabViewStyle(.page)
                    .frame(height: 240)
                    .padding(.top, DS.Spacing.lg)
                }

                // MARK: Name + Price
                VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                    Text(food.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.textPrimary)

                    PriceText(amount: food.price, font: .title3, fontWeight: .semibold)
                }
                .padding(.horizontal, DS.Spacing.xl)

                // MARK: Description
                if let desc = food.foodDescription, !desc.isEmpty {
                    Text(desc)
                        .font(.body)
                        .foregroundColor(.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.horizontal, DS.Spacing.xl)
                }

                Spacer(minLength: DS.Spacing.xxl)
            }
        }
        .background(Color.appBackground.ignoresSafeArea())
        .navigationTitle(food.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { showEdit = true }
                    .foregroundColor(.primaryGreen)
                    .fontWeight(.semibold)
            }
        }
        .fullScreenCover(isPresented: $showFullscreen) {
            let imageData = allImages.indices.contains(selectedImageIndex)
                ? allImages[selectedImageIndex]
                : allImages.first
            ZStack(alignment: .topTrailing) {
                Color.black.ignoresSafeArea()
                if let data = imageData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                Button { showFullscreen = false } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title)
                        .foregroundStyle(.white, .black.opacity(0.4))
                        .padding(DS.Spacing.lg)
                }
            }
        }
        .sheet(isPresented: $showEdit) {
            EditFoodView(
                foodId: food.id,
                name: food.name,
                price: food.price,
                description: food.foodDescription,
                imageData: food.image,
                images: food.images
            ) { name, price, description, imageData, images in
                onUpdate?(name, price, description, imageData, images)
            }
        }
    }
}

#Preview {
    NavigationStack {
        FoodDetailView(
            food: {
                let f = Food(name: "Nasi Goreng", price: 25000,
                             foodDescription: "Indonesian fried rice with egg, vegetables, and kecap manis.", image: nil)
                return f
            }()
        )
    }
    .modelContainer(for: Food.self, inMemory: true)
}
