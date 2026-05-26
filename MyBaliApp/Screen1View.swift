
import SwiftUI

// MARK: - Reusable Input Field
struct PlanInputField: View {
    let label: String
    let placeholder: String
    let icon: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.xs) {
            Label(label, systemImage: icon)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.textSecondary)
                .textCase(.uppercase)
                .tracking(0.5)

            HStack(spacing: DS.Spacing.xs) {
                TextField(placeholder, text: $text)
                    .keyboardType(.numberPad)
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundColor(.textPrimary)
            }
            .padding(.horizontal, DS.Spacing.md)
            .padding(.vertical, DS.Spacing.sm)
            .background(
                RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                    .fill(Color(.systemGray6))
            )
            .overlay(
                RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                    .stroke(Color.primaryGreen.opacity(0.0), lineWidth: 1.5)
            )
        }
    }
}

// MARK: - Week Plan Card (used when plan is shown)
struct WeekPlanCard: View {
    let day: DayPlan

    func totalForDay(_ meals: [Food]) -> Int {
        meals.reduce(0) { $0 + $1.price }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Day header
            HStack {
                Text(day.day)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.textPrimary)
                Spacer()
                Text("Rp\(formatPrice(totalForDay(day.meals)))")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.primaryGreen)
            }
            .padding(.horizontal, DS.Spacing.md)
            .padding(.vertical, DS.Spacing.sm)
            .background(Color.primarySurface)

            Divider().overlay(Color.primaryLight)

            // Meals
            ForEach(Array(day.meals.enumerated()), id: \.element.id) { idx, food in
                HStack(spacing: DS.Spacing.sm) {
                    Image(food.image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 52, height: 52)
                        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous))

                    VStack(alignment: .leading, spacing: 2) {
                        Text(food.name)
                            .font(.callout)
                            .fontWeight(.semibold)
                            .foregroundColor(.textPrimary)
                            .lineLimit(1)
                        Text("Rp\(formatPrice(food.price))")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.primaryGreen)
                    }
                    Spacer()
                }
                .padding(.horizontal, DS.Spacing.md)
                .padding(.vertical, DS.Spacing.sm)

                if idx < day.meals.count - 1 {
                    Divider()
                        .padding(.leading, DS.Spacing.md + 52 + DS.Spacing.sm)
                        .overlay(Color(.systemGray5))
                }
            }
        }
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.lg, style: .continuous))
        .shadow(color: .cardShadowGreen, radius: 8, x: 0, y: 3)
    }
}

// MARK: - Screen 1: Home / Plan View
struct Screen1View: View {

    func totalForDay(_ meals: [Food]) -> Int  { meals.reduce(0) { $0 + $1.price } }
    func totalForWeek(_ plan: [DayPlan]) -> Int { plan.reduce(0) { $0 + totalForDay($1.meals) } }

    @State private var budget       = ""
    @State private var mealsPerDay  = ""
    @State private var showPlan     = false
    @State private var buttonPressed = false

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: DS.Spacing.xl) {

                // MARK: Hero Header
                HStack(alignment: .top, spacing: DS.Spacing.md) {
                    VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                        Text("Hi Imelda!")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.textPrimary)

                        Text("Plan your meals \(Text("smarter").foregroundStyle(Color.primaryGreen))")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.textSecondary)

                        Text("Enter your budget and meals per day to get a personalised plan.")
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

                // MARK: Input Section
                VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                    Text("Budget & Meals")
                        .font(.footnote)
                        .fontWeight(.semibold)
                        .foregroundColor(.textTertiary)
                        .textCase(.uppercase)
                        .tracking(0.6)

                    HStack(spacing: DS.Spacing.sm) {
                        PlanInputField(label: "Your Budget",    placeholder: "e.g. 50000", icon: "creditcard", text: $budget)
                        PlanInputField(label: "Meals per Day",  placeholder: "e.g. 3",     icon: "fork.knife", text: $mealsPerDay)
                    }
                }

                // MARK: CTA Button
                Button {
                    let gen = UIImpactFeedbackGenerator(style: .medium)
                    gen.impactOccurred()
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                        showPlan.toggle()
                    }
                } label: {
                    HStack(spacing: DS.Spacing.xs) {
                        Image(systemName: showPlan ? "calendar.badge.minus" : "calendar.badge.plus")
                            .font(.body.weight(.semibold))
                        Text(showPlan ? "Hide Plan" : "Make a Plan")
                            .font(.body.weight(.bold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, DS.Spacing.md)
                    .background(
                        LinearGradient(
                            colors: [.primaryGreen, Color(red: 21/255, green: 102/255, blue: 69/255)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
                    .shadow(color: Color.primaryGreen.opacity(0.3), radius: 10, x: 0, y: 4)
                }
                .scaleEffect(buttonPressed ? 0.97 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: buttonPressed)
                .simultaneousGesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { _ in buttonPressed = true }
                        .onEnded   { _ in buttonPressed = false }
                )

                // MARK: Week Plan
                if showPlan {
                    VStack(alignment: .leading, spacing: DS.Spacing.md) {

                        // Total summary card
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Estimated Weekly Total")
                                    .font(.caption)
                                    .foregroundColor(.textSecondary)
                                Text("Rp\(formatPrice(totalForWeek(weeklyPlan)))")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.primaryGreen)
                            }
                            Spacer()
                            Image(systemName: "chart.bar.fill")
                                .font(.title2)
                                .foregroundColor(.primaryGreen.opacity(0.25))
                        }
                        .padding(DS.Spacing.lg)
                        .background(
                            RoundedRectangle(cornerRadius: DS.Radius.lg, style: .continuous)
                                .fill(Color.primarySurface)
                                .overlay(
                                    RoundedRectangle(cornerRadius: DS.Radius.lg, style: .continuous)
                                        .stroke(Color.primaryGreen.opacity(0.15), lineWidth: 1)
                                )
                        )

                        // Day cards
                        ForEach(weeklyPlan) { day in
                            WeekPlanCard(day: day)
                        }
                    }
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }

                Spacer(minLength: DS.Spacing.xxl)
            }
            .padding(.horizontal, DS.Spacing.xl)
            .padding(.top, DS.Spacing.lg)
        }
        .background(Color.appBackground.ignoresSafeArea())
    }
}

#Preview {
    Screen1View()
}
