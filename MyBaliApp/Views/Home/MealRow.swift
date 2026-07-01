//
//  MealRow.swift
//  MyBaliApp
//
//  A single food item row inside the weekly plan list.
//  Shows a thumbnail, name, price, and short description.
//

import SwiftUI

struct MealRow: View {
    let name: String
    let price: Double
    let description: String?
    let imageData: Data?
    var showDivider: Bool = true

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: DS.Spacing.sm) {
                FoodThumbnail(imageData: imageData, size: 64)

                VStack(alignment: .leading, spacing: 4) {
                    Text(name)
                        .font(.callout)
                        .fontWeight(.semibold)
                        .foregroundColor(.textPrimary)
                        .lineLimit(1)

                    PriceText(amount: price, font: .subheadline, fontWeight: .semibold)

                    if let desc = description, !desc.isEmpty {
                        Text(desc)
                            .font(.caption)
                            .foregroundColor(.textSecondary)
                            .lineLimit(2)
                    }
                }

                Spacer(minLength: 0)
            }
            .padding(.vertical, DS.Spacing.sm)

            if showDivider {
                Divider()
                    .overlay(Color(.systemGray5))
            }
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        MealRow(
            name: "Nasi Goreng Ibu Lala",
            price: 15000,
            description: "Jl. Aa, flavourful and really filling",
            imageData: nil
        )
        MealRow(
            name: "Nasi Jinggo Bu Komang",
            price: 10000,
            description: "Denpasar street food, small but very tasty",
            imageData: nil,
            showDivider: false
        )
    }
    .padding(.horizontal)
}
