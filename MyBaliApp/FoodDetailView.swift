
import SwiftUI
import MapKit

// MARK: - Info Row
private struct InfoRow: View {
    let icon: String
    let label: String
    let value: String
    var iconColor: Color = .primaryGreen

    var body: some View {
        HStack(spacing: DS.Spacing.sm) {
            ZStack {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(Color.primaryLight)
                    .frame(width: 34, height: 34)
                Image(systemName: icon)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(iconColor)
            }
            VStack(alignment: .leading, spacing: 1) {
                Text(label)
                    .font(.caption).foregroundColor(.textTertiary)
                Text(value)
                    .font(.subheadline).fontWeight(.medium).foregroundColor(.textPrimary)
            }
            Spacer()
        }
    }
}

// MARK: - Tag Chip
private struct TagChip: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.caption).fontWeight(.semibold)
            .foregroundColor(.primaryGreen)
            .padding(.horizontal, DS.Spacing.xs)
            .padding(.vertical, DS.Spacing.micro + 1)
            .background(Capsule().fill(Color.primaryLight))
    }
}

// MARK: - Section Card
private struct SectionCard<Content: View>: View {
    let title: String
    let icon: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.md) {
            Label(title, systemImage: icon)
                .font(.subheadline).fontWeight(.semibold)
                .foregroundColor(.textPrimary)
            content
        }
        .padding(DS.Spacing.lg)
        .background(
            RoundedRectangle(cornerRadius: DS.Radius.xl, style: .continuous)
                .fill(Color.white)
                .shadow(color: .cardShadowGreen, radius: 10, x: 0, y: 4)
        )
    }
}

// MARK: - Map Snapshot View
private struct MapSnapshotView: View {
    let coordinate: CLLocationCoordinate2D
    @State private var mapImage: UIImage? = nil

    var body: some View {
        Group {
            if let img = mapImage {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
            } else {
                RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                    .fill(Color.primarySurface)
                    .frame(height: 150)
                    .overlay(ProgressView().tint(.primaryGreen))
            }
        }
        .onAppear { renderSnapshot() }
    }

    private func renderSnapshot() {
        let opts = MKMapSnapshotter.Options()
        opts.region = MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )
        opts.size  = CGSize(width: 360, height: 200)
        opts.scale = UIScreen.main.scale
        MKMapSnapshotter(options: opts).start { snap, _ in
            DispatchQueue.main.async { mapImage = snap?.image }
        }
    }
}

// MARK: - Food Detail View
struct FoodDetailView: View {
    let food: Food
    @Environment(\.dismiss) private var dismiss

    @State private var isFavourited  = false
    @State private var heartScale    : CGFloat = 1.0
    @State private var ctaPressed    = false
    @State private var headerVisible = true

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.appBackground.ignoresSafeArea()

            // Main scroll content
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 0) {

                    // MARK: Hero Image
                    ZStack(alignment: .bottom) {
                        Image(food.image)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 300)
                            .clipped()

                        // Gradient overlay
                        LinearGradient(
                            colors: [.clear, Color.black.opacity(0.35)],
                            startPoint: .center, endPoint: .bottom
                        )

                        // Bottom left price badge over image
                        HStack {
                            Text("Rp\(formatPrice(food.price))")
                                .font(.title3).fontWeight(.bold).foregroundColor(.white)
                                .padding(.horizontal, DS.Spacing.md)
                                .padding(.vertical, DS.Spacing.xs)
                                .background(
                                    Capsule().fill(Color.primaryGreen.opacity(0.92))
                                        .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
                                )
                            Spacer()
                            // Star rating overlay
                            HStack(spacing: 4) {
                                Image(systemName: "star.fill")
                                    .font(.caption).foregroundColor(.yellow)
                                Text(String(format: "%.1f", food.rating))
                                    .font(.subheadline).fontWeight(.bold).foregroundColor(.white)
                            }
                            .padding(.horizontal, DS.Spacing.sm)
                            .padding(.vertical, DS.Spacing.xs)
                            .background(Capsule().fill(.ultraThinMaterial))
                        }
                        .padding(DS.Spacing.lg)
                    }
                    .frame(height: 300)

                    // MARK: Content
                    VStack(alignment: .leading, spacing: DS.Spacing.lg) {

                        // Name + Tags
                        VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                            Text(food.name)
                                .font(.title2).fontWeight(.bold)
                                .foregroundColor(.textPrimary)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: DS.Spacing.xs) {
                                    ForEach(food.tags, id: \.self) { tag in TagChip(text: tag) }
                                }
                            }
                        }
                        .padding(.top, DS.Spacing.lg)

                        // Description card
                        SectionCard(title: "About this dish", icon: "text.alignleft") {
                            Text(food.description)
                                .font(.callout)
                                .foregroundColor(.textSecondary)
                                .lineSpacing(5)
                        }

                        // Quick info card
                        SectionCard(title: "Details", icon: "info.circle") {
                            VStack(spacing: DS.Spacing.md) {
                                InfoRow(icon: "flame.fill",     label: "Calories",  value: food.calories,  iconColor: .orange)
                                Divider()
                                InfoRow(icon: "clock.fill",     label: "Hours",     value: food.hours)
                                Divider()
                                InfoRow(icon: "mappin.circle.fill", label: "Distance", value: food.distance)
                            }
                        }

                        // Location card
                        SectionCard(title: "Location", icon: "map") {
                            VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                                MapSnapshotView(coordinate: food.coordinate)

                                HStack {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(food.address)
                                            .font(.subheadline).fontWeight(.medium)
                                            .foregroundColor(.textPrimary)
                                        Text(food.distance + " away")
                                            .font(.caption).foregroundColor(.textTertiary)
                                    }
                                    Spacer()
                                    Button {
                                        let item = MKMapItem(placemark: MKPlacemark(coordinate: food.coordinate))
                                        item.name = food.name
                                        item.openInMaps()
                                    } label: {
                                        Label("Open", systemImage: "arrow.triangle.turn.up.right.circle.fill")
                                            .font(.caption.weight(.semibold))
                                            .foregroundColor(.primaryGreen)
                                            .padding(.horizontal, DS.Spacing.sm)
                                            .padding(.vertical, DS.Spacing.xs)
                                            .background(
                                                Capsule().fill(Color.primaryLight)
                                            )
                                    }
                                }
                            }
                        }

                        // Bottom spacer for CTA
                        Spacer().frame(height: 100)
                    }
                    .padding(.horizontal, DS.Spacing.xl)
                }
            }
            .ignoresSafeArea(edges: .top)

            // MARK: Floating Bottom CTA
            VStack(spacing: 0) {
                Divider().overlay(Color(.systemGray5))
                HStack(spacing: DS.Spacing.md) {
                    // Favourite button
                    Button {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.5)) {
                            isFavourited.toggle()
                            heartScale = 1.35
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) { heartScale = 1.0 }
                        }
                    } label: {
                        Image(systemName: isFavourited ? "heart.fill" : "heart")
                            .font(.title3)
                            .foregroundColor(isFavourited ? .red : .textSecondary)
                            .frame(width: 52, height: 52)
                            .background(
                                RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                                    .fill(Color(.systemGray6))
                            )
                            .scaleEffect(heartScale)
                    }

                    // Add to plan CTA
                    Button {
                        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                        print("Added \(food.name) to plan")
                    } label: {
                        HStack(spacing: DS.Spacing.xs) {
                            Image(systemName: "plus.circle.fill").font(.body.weight(.semibold))
                            Text("Add to Plan").font(.body.weight(.bold))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(
                            LinearGradient(
                                colors: [.primaryGreen, Color(red: 21/255, green: 102/255, blue: 69/255)],
                                startPoint: .topLeading, endPoint: .bottomTrailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
                        .shadow(color: Color.primaryGreen.opacity(0.3), radius: 10, y: 4)
                    }
                    .scaleEffect(ctaPressed ? 0.97 : 1.0)
                    .animation(.spring(response: 0.3, dampingFraction: 0.6), value: ctaPressed)
                    .simultaneousGesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { _ in ctaPressed = true }
                            .onEnded   { _ in ctaPressed = false }
                    )
                }
                .padding(.horizontal, DS.Spacing.xl)
                .padding(.top, DS.Spacing.sm)
                .padding(.bottom, DS.Spacing.xl)
                .background(.ultraThinMaterial)
            }
        }
        // Custom nav bar overlay
        .overlay(alignment: .topLeading) {
            HStack {
                Button { dismiss() } label: {
                    Image(systemName: "chevron.left")
                        .font(.body.weight(.semibold))
                        .foregroundColor(.textPrimary)
                        .frame(width: 36, height: 36)
                        .background(Circle().fill(.ultraThinMaterial))
                }
                Spacer()
                Button {
                    // share
                } label: {
                    Image(systemName: "square.and.arrow.up")
                        .font(.body.weight(.medium))
                        .foregroundColor(.textPrimary)
                        .frame(width: 36, height: 36)
                        .background(Circle().fill(.ultraThinMaterial))
                }
            }
            .padding(.horizontal, DS.Spacing.xl)
            .padding(.top, 52)
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    NavigationStack {
        FoodDetailView(food: foods[0])
    }
}
