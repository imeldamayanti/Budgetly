//
//  FloatingAddButton.swift
//  MyBaliApp
//
//  Fixed-position circular green button with a + icon.
//  Placed via ZStack overlay in the parent view.
//

import SwiftUI

struct FloatingAddButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "plus")
                .font(.title3.weight(.semibold))
                .foregroundColor(.white)
                .frame(width: 52, height: 52)
                .background(
                    Circle()
                        .fill(Color.primaryGreen)
                        .shadow(color: .cardShadowGreen, radius: 8, x: 0, y: 4)
                )
        }
    }
}

#Preview {
    ZStack(alignment: .bottomTrailing) {
        Color.appBackground.ignoresSafeArea()
        FloatingAddButton { }
            .padding(.trailing, DS.Spacing.xl)
            .padding(.bottom, DS.Spacing.xl)
    }
}
