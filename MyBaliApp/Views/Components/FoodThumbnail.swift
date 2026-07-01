//
//  FoodThumbnail.swift
//  MyBaliApp
//
//  Reusable food image component.
//  Converts Data? → UIImage. Shows a placeholder when data is nil or invalid.
//

import SwiftUI

struct FoodThumbnail: View {
    let imageData: Data?
    var size: CGFloat = 64

    var body: some View {
        Group {
            if let data = imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    Color.primaryLight
                    Image(systemName: "fork.knife")
                        .font(.system(size: size * 0.35, weight: .medium))
                        .foregroundColor(.primaryGreen)
                }
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous))
    }
}

#Preview {
    VStack(spacing: DS.Spacing.lg) {
        // Nil data → placeholder
        FoodThumbnail(imageData: nil, size: 72)

        // Small size
        FoodThumbnail(imageData: nil, size: 48)
    }
    .padding()
}
