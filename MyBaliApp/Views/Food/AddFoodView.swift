//
//  AddFoodView.swift
//  MyBaliApp
//
//  Sheet for adding a new food item.
//  Phase 3 — form only. No persistence until Phase 5.
//  P10-02: Live Indonesian dot-separator price formatting (Issue 008b).
//  P11-08: Multi-image selection (Issue 018).
//

import SwiftUI
import PhotosUI

struct AddFoodView: View {
    @Environment(\.dismiss) private var dismiss

    /// Called on Save with (name, price, description?, primaryImage?, allImages).
    var onSave: ((String, Double, String?, Data?, [Data]) -> Void)? = nil

    @State private var name: String = ""
    @State private var priceText: String = ""     // display-formatted string, e.g. "15.000"
    @State private var rawPrice: Double? = nil    // parsed numeric value for validation + save
    @State private var description: String = ""
    @State private var selectedPhotoItems: [PhotosPickerItem] = []
    @State private var selectedImages: [Data] = []

    // MARK: - Helpers

    /// Formats a raw digit string with Indonesian dot thousands separators.
    /// "15000" → "15.000", "1000000" → "1.000.000", "" → "".
    private static func applyDotFormat(to digits: String) -> String {
        guard !digits.isEmpty else { return "" }
        // Manual chunking — locale-safe, never conflicts with decimal separator
        var result = ""
        for (i, c) in digits.reversed().enumerated() {
            if i > 0 && i % 3 == 0 { result = "." + result }
            result = String(c) + result
        }
        return result
    }

    /// Binding that applies dot-format inline on every keystroke.
    private var priceBinding: Binding<String> {
        Binding(
            get: { priceText },
            set: { newValue in
                let digits = newValue.filter { $0.isNumber }
                rawPrice = digits.isEmpty ? nil : Double(digits)
                priceText = Self.applyDotFormat(to: digits)
            }
        )
    }

    private var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty && rawPrice != nil
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Food Details") {
                    TextField("Name", text: $name)

                    HStack {
                        Text("Rp")
                            .foregroundColor(.textSecondary)
                        TextField("Price (e.g. 15.000)", text: priceBinding)
                            .keyboardType(.numberPad)
                    }

                    TextField("Description (optional)", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section("Photos (optional)") {
                    // Thumbnail row — shown when images are selected
                    if !selectedImages.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: DS.Spacing.sm) {
                                ForEach(Array(selectedImages.enumerated()), id: \.offset) { i, data in
                                    if let uiImage = UIImage(data: data) {
                                        ZStack(alignment: .topTrailing) {
                                            Image(uiImage: uiImage)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: 64, height: 64)
                                                .clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm))
                                            Button { selectedImages.remove(at: i) } label: {
                                                Image(systemName: "xmark.circle.fill")
                                                    .foregroundStyle(.white, .black.opacity(0.6))
                                                    .font(.callout)
                                            }
                                            .padding(2)
                                        }
                                    }
                                }
                            }
                            .padding(.vertical, DS.Spacing.xs)
                        }
                    }

                    // Picker button
                    PhotosPicker(
                        selection: $selectedPhotoItems,
                        maxSelectionCount: 5,
                        matching: .images
                    ) {
                        HStack {
                            Image(systemName: "photo.badge.plus")
                                .font(.title2)
                                .foregroundColor(.primaryGreen)
                            Text(selectedImages.isEmpty ? "Choose photos" : "Change selection")
                                .foregroundColor(.primaryGreen)
                        }
                    }
                    .onChange(of: selectedPhotoItems) { _, items in
                        Task {
                            var loaded: [Data] = []
                            for item in items {
                                if let data = try? await item.loadTransferable(type: Data.self) {
                                    loaded.append(data)
                                }
                            }
                            selectedImages = loaded
                        }
                    }
                }
            }
            .navigationTitle("Add Food")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if let price = rawPrice {
                            onSave?(
                                name.trimmingCharacters(in: .whitespaces),
                                price,
                                description.isEmpty ? nil : description,
                                selectedImages.first,
                                selectedImages
                            )
                        }
                        dismiss()
                    }
                    .disabled(!isFormValid)
                }
            }
        }
    }
}

#Preview {
    AddFoodView()
}
