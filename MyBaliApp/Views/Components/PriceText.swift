//
//  PriceText.swift
//  MyBaliApp
//
//  Reusable price label formatted as Indonesian Rupiah.
//  Example: PriceText(amount: 15000) → "Rp15.000"
//

import SwiftUI

struct PriceText: View {
    let amount: Double
    var font: Font = .subheadline
    var fontWeight: Font.Weight = .bold
    var color: Color = .primaryGreen

    var body: some View {
        Text(formatPrice(amount))
            .font(font)
            .fontWeight(fontWeight)
            .foregroundColor(color)
    }
}

#Preview {
    VStack(alignment: .leading, spacing: DS.Spacing.md) {
        PriceText(amount: 15000)
        PriceText(amount: 10000, font: .caption, fontWeight: .semibold)
        PriceText(amount: 245000, font: .title3, fontWeight: .bold)
        PriceText(amount: 300, font: .body, fontWeight: .medium, color: .textSecondary)
    }
    .padding()
}
