
import SwiftUI

// MARK: - Food Card
struct FoodCardView: View {
    let food:  Food
    let index: Int
    @State private var isPressed    = false
    @State private var hasAppeared  = false

    var body: some View {
        HStack(spacing: DS.Spacing.sm) {
            Image(food.image)
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 80)
                .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))

            VStack(alignment: .leading, spacing: DS.Spacing.micro) {
                Text(food.name)
                    .font(.callout).fontWeight(.semibold)
                    .foregroundColor(.textPrimary).lineLimit(1)

                Text("Rp\(formatPrice(food.price))")
                    .font(.subheadline).fontWeight(.bold)
                    .foregroundColor(.primaryGreen)
                    .padding(.horizontal, DS.Spacing.xs)
                    .padding(.vertical, DS.Spacing.micro)
                    .background(Capsule().fill(Color.primaryLight))

                HStack(spacing: 3) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 10)).foregroundColor(.accentGreen)
                    Text(String(format: "%.1f", food.rating))
                        .font(.caption).fontWeight(.semibold).foregroundColor(.textSecondary)
                    Text("·").foregroundColor(.textTertiary)
                    Text(food.review)
                        .font(.caption).foregroundColor(.textSecondary).lineLimit(1)
                }
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold)).foregroundColor(.textTertiary)
        }
        .padding(DS.Spacing.md)
        .background(
            RoundedRectangle(cornerRadius: DS.Radius.lg, style: .continuous)
                .fill(Color.white)
                .shadow(color: .cardShadowGreen, radius: 8, x: 0, y: 4)
        )
        .scaleEffect(isPressed ? 0.97 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
        .onLongPressGesture(minimumDuration: .infinity, pressing: { isPressed = $0 }, perform: {})
        .opacity(hasAppeared ? 1 : 0)
        .offset(y: hasAppeared ? 0 : 16)
        .animation(.spring(response: 0.5, dampingFraction: 0.8).delay(Double(index) * 0.055), value: hasAppeared)
        .onAppear { hasAppeared = true }
    }
}

// MARK: - Floating Add Button
struct FloatingAddButton: View {
    @State private var pulse = false
    var body: some View {
        Button {
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        } label: {
            Image(systemName: "plus")
                .font(.title3.weight(.semibold)).foregroundColor(.white)
                .frame(width: 56, height: 56)
                .background(
                    LinearGradient(
                        colors: [.primaryGreen, Color(red: 21/255, green: 102/255, blue: 69/255)],
                        startPoint: .topLeading, endPoint: .bottomTrailing
                    )
                )
                .clipShape(Circle())
                .shadow(color: Color.primaryGreen.opacity(pulse ? 0.38 : 0.22),
                        radius: pulse ? 15 : 9, x: 0, y: pulse ? 6 : 3)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) { pulse = true }
        }
    }
}

// MARK: - Screen 2: Foods List
struct Screen2View: View {
    @State private var selectedFood: Food? = nil
    @State private var showDetail = false

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                Color.appBackground.ignoresSafeArea()
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                        VStack(alignment: .leading, spacing: DS.Spacing.micro) {
                            Text("Foods \(Text("List").foregroundStyle(Color.primaryGreen))")
                                .font(.title).fontWeight(.bold)
                                .foregroundColor(.textPrimary).tracking(-0.5)
                            Text("Find affordable meals near you")
                                .font(.subheadline).foregroundColor(.textSecondary)
                            Text("\(foods.count) meals available")
                                .font(.caption).foregroundColor(.textTertiary).padding(.top, 2)
                        }
                        .padding(.bottom, DS.Spacing.sm)

                        LazyVStack(spacing: DS.Spacing.sm) {
                            ForEach(Array(foods.enumerated()), id: \.element.id) { index, food in
                                FoodCardView(food: food, index: index)
                                    .onTapGesture {
                                        selectedFood = food
                                        showDetail = true
                                    }
                            }
                        }
                        Spacer().frame(height: 88)
                    }
                    .padding(.horizontal, DS.Spacing.xl)
                    .padding(.top, DS.Spacing.lg)
                }
                FloatingAddButton()
                    .padding(.trailing, DS.Spacing.xl)
                    .padding(.bottom, DS.Spacing.xl)
            }
            .navigationDestination(isPresented: $showDetail) {
                if let food = selectedFood { FoodDetailView(food: food) }
            }
        }
    }
}

// we can make a class for store an object
//@model
//class Foods{
//    var nama : tipe data
//    init(self.).
//    self..

#Preview { Screen2View() }
