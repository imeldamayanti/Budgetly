//
//  DesignSystem.swift
//  MyBaliApp
//
//  Single source of truth for all design tokens:
//  colors, spacing, corner radii, and shared formatters.
//

import SwiftUI

// MARK: - Color Palette

extension Color {
    static let primaryGreen    = Color(red: 27/255,  green: 122/255, blue: 83/255)
    static let accentGreen     = Color(red: 52/255,  green: 211/255, blue: 153/255)
    static let primaryLight    = Color(red: 232/255, green: 245/255, blue: 238/255)
    static let primarySurface  = Color(red: 240/255, green: 249/255, blue: 244/255)
    static let textPrimary     = Color(red: 26/255,  green: 26/255,  blue: 46/255)
    static let textSecondary   = Color(red: 107/255, green: 114/255, blue: 128/255)
    static let textTertiary    = Color(red: 156/255, green: 163/255, blue: 175/255)
    static let appBackground   = Color(red: 250/255, green: 251/255, blue: 252/255)
    static let cardShadowGreen = Color(red: 27/255,  green: 122/255, blue: 83/255).opacity(0.09)
}

// MARK: - Spacing & Radius

enum DS {
    enum Spacing {
        static let micro: CGFloat = 4
        static let xs:    CGFloat = 8
        static let sm:    CGFloat = 12
        static let md:    CGFloat = 16
        static let lg:    CGFloat = 20
        static let xl:    CGFloat = 24
        static let xxl:   CGFloat = 32
    }
    enum Radius {
        static let sm: CGFloat = 10
        static let md: CGFloat = 14
        static let lg: CGFloat = 18
        static let xl: CGFloat = 24
    }
}

// MARK: - Price Formatter

/// Formats a Double as Indonesian Rupiah string.
/// Example: 15000 → "Rp15.000"
func formatPrice(_ price: Double) -> String {
    let f = NumberFormatter()
    f.numberStyle = .decimal
    f.groupingSeparator = "."
    f.maximumFractionDigits = 0
    return "Rp" + (f.string(from: NSNumber(value: price)) ?? "\(Int(price))")
}

/// Formats an Int as Indonesian Rupiah string (legacy overload for SampleFood.price).
func formatPrice(_ price: Int) -> String {
    formatPrice(Double(price))
}
