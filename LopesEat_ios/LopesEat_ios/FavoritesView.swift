import SwiftUI

struct FavoritesView: View
{
    @State private var favorites: [Meal] = []

    var body: some View
    {
        NavigationStack
        {
            Group
            {
                if favorites.isEmpty
                {
                    emptyState
                }
                else
                {
                    List(favorites)
                    { meal in
                        mealRow(meal)
                    }
                    .listStyle(.plain)
                }
            }
            .background(Theme.background)
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var emptyState: some View
    {
        VStack(spacing: 16)
        {
            Spacer()

            Image(systemName: "star.fill")
                .font(.system(size: 52))
                .foregroundStyle(Theme.progressTrack)

            Text("No Favorites Yet")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(Theme.textPrimary)

            Text("Meals you save will appear here\nso you can find them quickly.")
                .font(.system(size: 15))
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)

            Spacer()
        }
        .padding(.horizontal, 32)
    }

    private func mealRow(_ meal: Meal) -> some View
    {
        HStack(spacing: 14)
        {
            Image(systemName: meal.systemImage)
                .font(.system(size: 22))
                .foregroundStyle(meal.accentColor)
                .frame(width: 44, height: 44)
                .background(meal.accentColor.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 2)
            {
                Text(meal.name)
                    .font(.system(size: 16, weight: .medium))
                Text(meal.restaurant)
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textSecondary)
            }

            Spacer()

            Text("\(meal.calories) cal")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(Theme.textSecondary)
        }
    }
}

#Preview
{
    FavoritesView()
        .environmentObject(AppState())
}
