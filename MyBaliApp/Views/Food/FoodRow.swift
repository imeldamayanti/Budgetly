//
//  FoodRow.swift
//  MyBaliApp
//
//  A single food item row in the Foods list.
//  Shows thumbnail, name, price (green), and description (2-line cap).
//

import SwiftUI

struct FoodRow: View {
    let name: String
    let price: Double
    let description: String?
    let imageData: Data?

    var body: some View {
        HStack(alignment: .top, spacing: DS.Spacing.sm) {
            FoodThumbnail(imageData: imageData, size: 72)

            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.callout)
                    .fontWeight(.bold)
                    .foregroundColor(.textPrimary)
                    .lineLimit(1)

                PriceText(amount: price, font: .subheadline, fontWeight: .bold)

                if let desc = description, !desc.isEmpty {
                    Text(desc)
                        .font(.caption)
                        .foregroundColor(.textSecondary)
                        .lineLimit(2)
                }
            }

            Spacer(minLength: 0)
        }
        .padding(.vertical, DS.Spacing.sm + 2)   // ~14pt
        .contentShape(Rectangle())                // full-width tap target
    }
}

#Preview {
    VStack(spacing: 0) {
        FoodRow(
            name: "Nasi Goreng Ibu Lala",
            price: 15000,
            description: "Jl. Aa, flavourful and really filling",
            imageData: nil
        )
        Divider()
        FoodRow(
            name: "Nasi Jinggo Bu Komang",
            price: 10000,
            description: "Denpasar street food, small but very tasty",
            imageData: nil
        )
        Divider()
        FoodRow(
            name: "Ayam Betutu Gilimanuk",
            price: 25000,
            description: "Spicy Balinese chicken, very famous",
            imageData: nil
        )
    }
    .padding(.horizontal, DS.Spacing.xl)
}
