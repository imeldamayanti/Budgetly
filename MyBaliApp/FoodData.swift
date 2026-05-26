//
//  FoodData.swift
//  MyBaliApp
//
//  Created by Imelda Damayanti on 12/03/26.
//

import Foundation
import SwiftUI
import MapKit

// MARK: - Shared Design System

extension Color {
    static let primaryGreen   = Color(red: 27/255,  green: 122/255, blue: 83/255)
    static let accentGreen    = Color(red: 52/255,  green: 211/255, blue: 153/255)
    static let primaryLight   = Color(red: 232/255, green: 245/255, blue: 238/255)
    static let primarySurface = Color(red: 240/255, green: 249/255, blue: 244/255)
    static let textPrimary    = Color(red: 26/255,  green: 26/255,  blue: 46/255)
    static let textSecondary  = Color(red: 107/255, green: 114/255, blue: 128/255)
    static let textTertiary   = Color(red: 156/255, green: 163/255, blue: 175/255)
    static let appBackground  = Color(red: 250/255, green: 251/255, blue: 252/255)
    static let cardShadowGreen = Color(red: 27/255, green: 122/255, blue: 83/255).opacity(0.09)
}

enum DS { // Design System
    enum Spacing {
        static let micro:   CGFloat = 4
        static let xs:      CGFloat = 8
        static let sm:      CGFloat = 12
        static let md:      CGFloat = 16
        static let lg:      CGFloat = 20
        static let xl:      CGFloat = 24
        static let xxl:     CGFloat = 32
    }
    enum Radius {
        static let sm:  CGFloat = 10
        static let md:  CGFloat = 14
        static let lg:  CGFloat = 18
        static let xl:  CGFloat = 24
    }
}

// MARK: - Price Formatter (shared)
func formatPrice(_ price: Int) -> String {
    let f = NumberFormatter()
    f.numberStyle = .decimal
    f.groupingSeparator = "."
    return f.string(from: NSNumber(value: price)) ?? "\(price)"
}

// MARK: - Data Models

struct Food: Identifiable {
    let id = UUID()
    let name:        String
    let price:       Int
    let review:      String
    let image:       String
    // Extended fields for detail screen
    let rating:      Double
    let address:     String
    let distance:    String
    let hours:       String
    let tags:        [String]
    let calories:    String
    let description: String
    let coordinate:  CLLocationCoordinate2D
}

struct DayPlan: Identifiable {
    let id = UUID(  )
    let day:   String
    let meals: [Food]
}

// MARK: - Data

let weeklyPlan = [
    DayPlan(day: "Monday",    meals: [foods[0], foods[1]]),
    DayPlan(day: "Tuesday",   meals: [foods[2], foods[3]]),
    DayPlan(day: "Wednesday", meals: [foods[4], foods[5]]),
    DayPlan(day: "Thursday",  meals: [foods[6], foods[7]]),
    DayPlan(day: "Friday",    meals: [foods[8], foods[9]]),
    DayPlan(day: "Saturday",  meals: [foods[1], foods[4]]),
    DayPlan(day: "Sunday",    meals: [foods[3], foods[6]])
]

let foods = [
    Food(name: "Nasi Goreng Ibu Lala",      price: 15000,
         review: "Flavourful and really filling",
         image: "nasigoreng",  rating: 4.7,
         address: "Jl. Gatot Subroto No. 12, Denpasar",
         distance: "1.2 km",   hours: "06:00 – 21:00",
         tags: ["Fried Rice", "Popular", "Filling"],
         calories: "~520 kcal",
         description: "A classic Balinese-style fried rice cooked with fresh local spices, egg, and crispy shallots. Rich in flavour and always freshly made to order.",
         coordinate: CLLocationCoordinate2D(latitude: -8.6500, longitude: 115.2167)),

    Food(name: "Nasi Jinggo Bu Komang",     price: 10000,
         review: "Denpasar street food, small but very tasty",
         image: "jinggo",      rating: 4.5,
         address: "Jl. Diponegoro, Denpasar Barat",
         distance: "0.8 km",   hours: "16:00 – 23:00",
         tags: ["Budget", "Street Food", "Night Market"],
         calories: "~320 kcal",
         description: "Iconic Balinese bite-sized rice parcel wrapped in banana leaf, paired with spicy shredded chicken and sambal. A Denpasar classic at an unbeatable price.",
         coordinate: CLLocationCoordinate2D(latitude: -8.6520, longitude: 115.2100)),

    Food(name: "Ayam Betutu Gilimanuk",     price: 25000,
         review: "Spicy Balinese chicken, very famous",
         image: "betutu",      rating: 4.9,
         address: "Jl. Gilimanuk, Melaya, Jembrana",
         distance: "3.5 km",   hours: "08:00 – 20:00",
         tags: ["Spicy", "Traditional", "Balinese"],
         calories: "~680 kcal",
         description: "Slow-cooked whole chicken marinated overnight in Balinese base genep spice paste, wrapped in banana leaf, and steamed to perfection. Bold, aromatic, legendary.",
         coordinate: CLLocationCoordinate2D(latitude: -8.1684, longitude: 114.4425)),

    Food(name: "Warung Nasi Bali Men Weti",  price: 20000,
         review: "Authentic nasi Bali with sambal",
         image: "ibu",         rating: 4.6,
         address: "Jl. Teuku Umar No. 88, Denpasar",
         distance: "2.1 km",   hours: "07:00 – 15:00",
         tags: ["Authentic", "Local Favourite", "Sambal"],
         calories: "~590 kcal",
         description: "A generous plate of steamed rice topped with an array of Balinese side dishes — lawar, satay lilit, and fiery sambal matah. A true taste of Bali.",
         coordinate: CLLocationCoordinate2D(latitude: -8.6670, longitude: 115.2100)),

    Food(name: "Mie Ayam Pak De",           price: 15000,
         review: "Simple chicken noodles, cheap and comforting",
         image: "mie",         rating: 4.3,
         address: "Jl. Hayam Wuruk No. 5, Denpasar",
         distance: "1.5 km",   hours: "09:00 – 17:00",
         tags: ["Noodles", "Comfort Food", "Lunch"],
         calories: "~450 kcal",
         description: "Springy egg noodles tossed in a savoury chicken oil sauce, topped with tender minced chicken, mushrooms, and crunchy wontons. Simple, satisfying, and affordable.",
         coordinate: CLLocationCoordinate2D(latitude: -8.6580, longitude: 115.2200)),

    Food(name: "Bakso Solo Pak Man",        price: 18000,
         review: "Beef meatball soup, warm and satisfying",
         image: "bakso",       rating: 4.4,
         address: "Jl. Imam Bonjol No. 23, Denpasar",
         distance: "1.8 km",   hours: "10:00 – 22:00",
         tags: ["Soup", "Meatballs", "Warm"],
         calories: "~480 kcal",
         description: "Handmade beef meatballs in a deep, clear broth served with glass noodles, tofu, and a drizzle of chilli oil. A true Solo classic that warms the soul.",
         coordinate: CLLocationCoordinate2D(latitude: -8.6600, longitude: 115.2150)),

    Food(name: "Nasi Campur Bali Bu Oki",   price: 22000,
         review: "Rich flavours with pork and sambal",
         image: "oki",         rating: 4.8,
         address: "Jl. Monkey Forest Rd, Ubud",
         distance: "4.2 km",   hours: "08:00 – 16:00",
         tags: ["Nasi Campur", "Pork", "Ubud"],
         calories: "~640 kcal",
         description: "Ubud's most celebrated nasi campur — a curated spread of crispy pork belly, spiced blood sausage, lawar hijau, and sambal embe on fragrant steamed rice.",
         coordinate: CLLocationCoordinate2D(latitude: -8.5069, longitude: 115.2625)),

    Food(name: "Warung Lalapan Surabaya",   price: 17000,
         review: "Fried chicken with fresh sambal",
         image: "lalapan",     rating: 4.2,
         address: "Jl. Raya Kuta No. 7, Kuta",
         distance: "5.0 km",   hours: "11:00 – 23:00",
         tags: ["Fried Chicken", "Lalapan", "Sambal"],
         calories: "~530 kcal",
         description: "Crispy golden fried chicken or catfish served with fresh raw vegetables, steamed rice, and a punchy house-made sambal. Fast, filling, and always fresh.",
         coordinate: CLLocationCoordinate2D(latitude: -8.7195, longitude: 115.1686)),

    Food(name: "Soto Ayam Lamongan",        price: 16000,
         review: "Yellow chicken soup with crispy koya",
         image: "soto",        rating: 4.5,
         address: "Jl. Sunset Road No. 44, Seminyak",
         distance: "3.8 km",   hours: "07:00 – 15:00",
         tags: ["Soup", "Chicken", "Breakfast"],
         calories: "~420 kcal",
         description: "Bright turmeric-yellow chicken broth poured over rice vermicelli, shredded chicken, and garnished with crispy koya powder. A beloved morning staple from East Java.",
         coordinate: CLLocationCoordinate2D(latitude: -8.6877, longitude: 115.1609)),

    Food(name: "Nasi Goreng Jawa Pak Budi", price: 20000,
         review: "Classic Indonesian fried rice",
         image: "nasgor",      rating: 4.6,
         address: "Jl. Raya Seminyak No. 99, Seminyak",
         distance: "4.5 km",   hours: "17:00 – 02:00",
         tags: ["Fried Rice", "Javanese", "Night Meal"],
         calories: "~560 kcal",
         description: "Javanese-style fried rice wok-tossed with sweet kecap manis, garlic, shallots, and topped with a fried egg, prawn crackers, and fresh cucumber. A midnight classic.",
         coordinate: CLLocationCoordinate2D(latitude: -8.6900, longitude: 115.1550))
]
