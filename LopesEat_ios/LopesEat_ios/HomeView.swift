import SwiftUI

struct HomeView: View
{
    @EnvironmentObject var appState: AppState
    @State private var selectedMealType: MealType = .all
    @State private var glassesOfWater = 0
    @State private var caloriesConsumed = 1240.0
    @State private var proteinConsumed = 68.0
    @State private var carbsConsumed = 145.0
    @State private var fatConsumed = 42.0

    private let calorieGoal = 2200.0
    private let proteinGoal = 150.0
    private let carbsGoal = 250.0
    private let fatGoal = 70.0
    private let waterGoal = 8

    private var greeting: String
    {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour
        {
        case 5..<12:  return "Good Morning"
        case 12..<17: return "Good Afternoon"
        default:       return "Good Evening"
        }
    }

    private var firstName: String
    {
        appState.currentUser?.firstName ?? "Lope"
    }

    private var filteredMeals: [Meal]
    {
        if selectedMealType == .all { return MockData.meals }
        return MockData.meals.filter { $0.mealType == selectedMealType }
    }

    var body: some View
    {
        NavigationStack
        {
            ScrollView(showsIndicators: false)
            {
                VStack(alignment: .leading, spacing: 28)
                {
                    greetingSection
                    mealFilterSection
                    mealCardsSection
                    nutritionSection
                    hydrationSection
                    tipsSection
                }
                .padding(.bottom, 24)
            }
            .background(Theme.background)
        }
    }

    // MARK: - Greeting

    private var greetingSection: some View
    {
        VStack(alignment: .leading, spacing: 4)
        {
            Text("\(greeting),")
                .font(.system(size: 16))
                .foregroundStyle(Theme.textSecondary)

            Text(firstName)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(Theme.textPrimary)

            Text("What would you like to eat?")
                .font(.system(size: 16))
                .foregroundStyle(Theme.textSecondary)
                .padding(.top, 4)
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
    }

    // MARK: - Meal type filter chips

    private var mealFilterSection: some View
    {
        ScrollView(.horizontal, showsIndicators: false)
        {
            HStack(spacing: 10)
            {
                ForEach(MealType.allCases)
                { type in
                    let isActive = selectedMealType == type

                    Button
                    {
                        withAnimation(.easeInOut(duration: 0.2))
                        {
                            selectedMealType = type
                        }
                    } label: {
                        Text(type.rawValue)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(isActive ? .white : Theme.textPrimary)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 10)
                            .background(isActive ? Theme.primaryPurple : Theme.card)
                            .clipShape(Capsule())
                            .shadow(color: .black.opacity(0.04), radius: 3, y: 1)
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }

    // MARK: - Meal cards

    private var mealCardsSection: some View
    {
        ScrollView(.horizontal, showsIndicators: false)
        {
            HStack(spacing: 14)
            {
                ForEach(filteredMeals)
                { meal in
                    mealCard(meal)
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private func mealCard(_ meal: Meal) -> some View
    {
        VStack(alignment: .leading, spacing: 12)
        {
            ZStack
            {
                RoundedRectangle(cornerRadius: 12)
                    .fill(meal.accentColor.opacity(0.12))
                    .frame(height: 100)

                Image(systemName: meal.systemImage)
                    .font(.system(size: 36))
                    .foregroundStyle(meal.accentColor)
            }

            VStack(alignment: .leading, spacing: 4)
            {
                Text(meal.name)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)

                Text(meal.restaurant)
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textSecondary)
                    .lineLimit(1)
            }

            HStack(spacing: 12)
            {
                Label("\(meal.calories)", systemImage: "flame.fill")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.orange)

                Label("\(Int(meal.protein))g", systemImage: "p.circle.fill")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.blue)
            }
        }
        .padding(12)
        .frame(width: 180)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.06), radius: 6, y: 3)
    }

    // MARK: - Nutrition

    private var nutritionSection: some View
    {
        VStack(alignment: .leading, spacing: 16)
        {
            Text("Today's Nutrition")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
                .padding(.horizontal, 20)

            VStack(spacing: 16)
            {
                calorieRing

                HStack(spacing: 12)
                {
                    macroBar(label: "Protein", value: proteinConsumed, goal: proteinGoal, color: .blue)
                    macroBar(label: "Carbs", value: carbsConsumed, goal: carbsGoal, color: .orange)
                    macroBar(label: "Fat", value: fatConsumed, goal: fatGoal, color: .pink)
                }
            }
            .padding(16)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
            .padding(.horizontal, 20)
        }
    }

    private var calorieRing: some View
    {
        let progress = min(caloriesConsumed / calorieGoal, 1.0)

        return ZStack
        {
            Circle()
                .stroke(Theme.progressTrack, lineWidth: 12)
                .frame(width: 120, height: 120)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(Theme.primaryPurple, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                .frame(width: 120, height: 120)
                .rotationEffect(.degrees(-90))

            VStack(spacing: 2)
            {
                Text("\(Int(caloriesConsumed))")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.textPrimary)

                Text("/ \(Int(calorieGoal)) cal")
                    .font(.system(size: 11))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private func macroBar(label: String, value: Double, goal: Double, color: Color) -> some View
    {
        let progress = min(value / goal, 1.0)

        return VStack(spacing: 6)
        {
            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(Theme.textSecondary)

            ZStack(alignment: .bottom)
            {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Theme.progressTrack)
                    .frame(width: 24, height: 80)

                RoundedRectangle(cornerRadius: 4)
                    .fill(color)
                    .frame(width: 24, height: 80 * progress)
            }

            Text("\(Int(value))g")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(color)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Hydration

    private var hydrationSection: some View
    {
        VStack(alignment: .leading, spacing: 16)
        {
            Text("Hydration")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
                .padding(.horizontal, 20)

            VStack(spacing: 16)
            {
                HStack
                {
                    Image(systemName: "drop.fill")
                        .font(.system(size: 28))
                        .foregroundStyle(Theme.hydrationBlue)

                    VStack(alignment: .leading, spacing: 2)
                    {
                        Text("\(glassesOfWater) of \(waterGoal) glasses")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Theme.textPrimary)

                        Text("\(glassesOfWater * 8) oz consumed")
                            .font(.system(size: 13))
                            .foregroundStyle(Theme.textSecondary)
                    }

                    Spacer()

                    HStack(spacing: 12)
                    {
                        Button
                        {
                            if glassesOfWater > 0 { glassesOfWater -= 1 }
                        } label: {
                            Image(systemName: "minus.circle.fill")
                                .font(.system(size: 28))
                                .foregroundStyle(Theme.textSecondary)
                        }

                        Button
                        {
                            if glassesOfWater < waterGoal { glassesOfWater += 1 }
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 28))
                                .foregroundStyle(Theme.hydrationBlue)
                        }
                    }
                }

                GeometryReader
                { geo in
                    ZStack(alignment: .leading)
                    {
                        Capsule()
                            .fill(Theme.progressTrack)
                            .frame(height: 8)

                        Capsule()
                            .fill(Theme.hydrationBlue)
                            .frame(
                                width: geo.size.width * (Double(glassesOfWater) / Double(waterGoal)),
                                height: 8
                            )
                            .animation(.easeInOut, value: glassesOfWater)
                    }
                }
                .frame(height: 8)
            }
            .padding(16)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
            .padding(.horizontal, 20)
        }
    }

    // MARK: - Tips

    private var tipsSection: some View
    {
        VStack(alignment: .leading, spacing: 16)
        {
            Text("Quick Tips")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
                .padding(.horizontal, 20)

            ScrollView(.horizontal, showsIndicators: false)
            {
                HStack(spacing: 12)
                {
                    ForEach(Array(MockData.tips.enumerated()), id: \.offset)
                    { _, tip in
                        Text(tip)
                            .font(.system(size: 14))
                            .foregroundStyle(Theme.textPrimary)
                            .padding(16)
                            .frame(width: 260, alignment: .leading)
                            .background(Theme.card)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                            .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

#Preview
{
    let state = AppState()
    let _ = state.currentUser = MockData.user

    MainTabView()
        .environmentObject(state)
}
