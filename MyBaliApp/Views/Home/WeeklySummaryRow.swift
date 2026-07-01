//
//  WeeklySummaryRow.swift
//  MyBaliApp
//
//  Displays the weekly total cost of the generated meal plan.
//  Shown only after plan generation (controlled by parent via showPlan).
//

import SwiftUI

struct WeeklySummaryRow: View {
    let total: Double

    var body: some View {
        HStack {
            Text("This Week Total")
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.textPrimary)

            Spacer()

            PriceText(amount: total, font: .headline, fontWeight: .bold)
        }
        .padding(.vertical, DS.Spacing.md)
        .padding(.horizontal, DS.Spacing.sm)
    }
}

#Preview {
    WeeklySummaryRow(total: 245000)
        .padding()
}
