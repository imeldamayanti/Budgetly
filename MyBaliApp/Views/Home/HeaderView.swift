//
//  HeaderView.swift
//  MyBaliApp
//
//  Home screen header: greeting text on the left, food illustration on the right.
//

import SwiftUI

struct HeaderView: View {
    var userName: String = "Imelda"

    var body: some View {
        HStack(alignment: .top, spacing: DS.Spacing.md) {
            VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                Text("Hi \(userName)!")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.textPrimary)

                // "smarter" in green, rest in secondary
                Text(planSubtitle())
                    .font(.body)

                Text("Enter your budget and how many meals you eat per day, and get a personalized plan")
                    .font(.caption)
                    .foregroundColor(.textTertiary)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, 2)
            }

            Spacer()

            Image("food")
                .resizable()
                .scaledToFit()
                .frame(width: 110, height: 110)
        }
        .padding(DS.Spacing.lg)
        .background(
            RoundedRectangle(cornerRadius: DS.Radius.xl, style: .continuous)
                .fill(Color.primarySurface)
        )
    }

    private func planSubtitle() -> AttributedString {
        var plan = AttributedString("Plan your meals ")
        plan.foregroundColor = .textSecondary

        var smarter = AttributedString("smarter")
        smarter.foregroundColor = .primaryGreen
        smarter.font = .body.bold()

        return plan + smarter
    }
}

#Preview {
    HeaderView()
        .padding()
}
