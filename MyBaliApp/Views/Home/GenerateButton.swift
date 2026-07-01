//
//  GenerateButton.swift
//  MyBaliApp
//
//  Full-width green CTA button with press-scale animation.
//

import SwiftUI

struct GenerateButton: View {
    let title: String
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.body)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(
                    RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                        .fill(Color.primaryGreen)
                )
        }
        .scaleEffect(isPressed ? 0.97 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded   { _ in isPressed = false }
        )
    }
}

#Preview {
    VStack(spacing: DS.Spacing.lg) {
        GenerateButton(title: "Make a Plan") { }
        GenerateButton(title: "Hide Plan") { }
    }
    .padding()
}
