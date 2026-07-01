//
//  InputFieldView.swift
//  MyBaliApp
//
//  Reusable labelled text field with rounded-rect background.
//  Used on HomeView for budget and meals-per-day inputs.
//

import SwiftUI

struct InputFieldView: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    /// Optional external focus binding. When nil, focus is tracked locally.
    var isFocused: FocusState<Bool>.Binding? = nil
    @FocusState private var localFocus: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.xs - 2) {
            Text(label)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.textSecondary)

            TextField(placeholder, text: $text)
                .keyboardType(keyboardType)
                .font(.body)
                .foregroundColor(.textPrimary)
                .padding(.horizontal, DS.Spacing.md)
                .padding(.vertical, DS.Spacing.sm)
                .background(
                    RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                        .fill(Color(.systemGray6))
                )
                .focused(isFocused ?? $localFocus)
        }
    }
}

#Preview {
    @Previewable @State var budget = ""
    @Previewable @State var meals = "2"

    VStack(spacing: DS.Spacing.lg) {
        InputFieldView(
            label: "Your Budget",
            placeholder: "Ex. 300",
            text: $budget,
            keyboardType: .numberPad
        )

        InputFieldView(
            label: "Meals per Day",
            placeholder: "Ex. 2",
            text: $meals,
            keyboardType: .numberPad
        )
    }
    .padding()
}
