import SwiftUI

// MARK: - User

struct User: Identifiable
{
    let id: String
    var firstName: String
    var lastName: String
    var email: String
    var gender: Gender

    enum Gender: String, CaseIterable
    {
        case male = "Male"
        case female = "Female"
    }
}

// MARK: - Meals

struct Meal: Identifiable
{
    let id = UUID()
    let name: String
    let restaurant: String
    let calories: Int
    let protein: Double
    let carbs: Double
    let fat: Double
    let mealType: MealType
    let systemImage: String
    let accentColor: Color
}

enum MealType: String, CaseIterable, Identifiable
{
    case all = "All"
    case breakfast = "Breakfast"
    case lunch = "Lunch"
    case dinner = "Dinner"
    case snack = "Snack"

    var id: String { rawValue }
}

// MARK: - Chat

struct ChatMessage: Identifiable
{
    let id = UUID()
    let content: String
    let isUser: Bool
    let timestamp: Date
}

// MARK: - Onboarding

enum QuestionType
{
    case singleSelect
    case multiSelect
    case mealsPerDay
    case heightInput
    case weightInput
    case goalWeightInput
}

struct QuestionOption: Identifiable, Hashable
{
    let id: String
    let label: String
    let emoji: String
    let subtitle: String

    init(id: String, label: String, emoji: String = "", subtitle: String = "")
    {
        self.id = id
        self.label = label
        self.emoji = emoji
        self.subtitle = subtitle
    }
}

struct Question: Identifiable
{
    let id: Int
    let title: String
    let subtitle: String
    let type: QuestionType
    let options: [QuestionOption]
    let searchable: Bool
    let hasNoneOption: Bool

    init(
        id: Int,
        title: String,
        subtitle: String = "",
        type: QuestionType,
        options: [QuestionOption] = [],
        searchable: Bool = false,
        hasNoneOption: Bool = false
    )
    {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.type = type
        self.options = options
        self.searchable = searchable
        self.hasNoneOption = hasNoneOption
    }
}

enum AnswerValue
{
    case single(String)
    case multi(Set<String>)
    case height(feet: Int, inches: Int)
    case weight(lbs: Double)
    case goalWeight(lbs: Double)
}

// MARK: - Mock Data

enum MockData
{
    static let user = User(
        id: "1",
        firstName: "Joshua",
        lastName: "Kirabo",
        email: "jkirabo@my.gcu.edu",
        gender: .male
    )

    static let meals: [Meal] =
    [
        Meal(name: "Grilled Chicken Bowl", restaurant: "Purple Greens", calories: 450,
             protein: 38, carbs: 42, fat: 12, mealType: .lunch,
             systemImage: "leaf.fill", accentColor: .green),
        Meal(name: "Protein Pancakes", restaurant: "Lopes Training Table", calories: 380,
             protein: 28, carbs: 48, fat: 8, mealType: .breakfast,
             systemImage: "flame.fill", accentColor: .orange),
        Meal(name: "Turkey Avocado Wrap", restaurant: "Einstein Bros", calories: 520,
             protein: 32, carbs: 45, fat: 22, mealType: .lunch,
             systemImage: "fork.knife", accentColor: Theme.primaryPurple),
        Meal(name: "Açaí Bowl", restaurant: "Nekter Juice Bar", calories: 340,
             protein: 8, carbs: 62, fat: 10, mealType: .breakfast,
             systemImage: "cup.and.saucer.fill", accentColor: .purple),
        Meal(name: "Salmon Teriyaki", restaurant: "Kaminari", calories: 580,
             protein: 42, carbs: 55, fat: 18, mealType: .dinner,
             systemImage: "fork.knife", accentColor: .red),
        Meal(name: "Mediterranean Salad", restaurant: "Pita Jungle", calories: 420,
             protein: 22, carbs: 38, fat: 20, mealType: .lunch,
             systemImage: "leaf.fill", accentColor: .mint),
        Meal(name: "BBQ Chicken Pizza", restaurant: "Canyon Pizza", calories: 650,
             protein: 35, carbs: 68, fat: 24, mealType: .dinner,
             systemImage: "flame.fill", accentColor: .red),
        Meal(name: "Smoothie Bowl", restaurant: "Fresh Fusion", calories: 290,
             protein: 12, carbs: 52, fat: 6, mealType: .snack,
             systemImage: "cup.and.saucer.fill", accentColor: .pink),
        Meal(name: "Chicken Burrito Bowl", restaurant: "Qdoba", calories: 560,
             protein: 40, carbs: 52, fat: 20, mealType: .lunch,
             systemImage: "flame.fill", accentColor: .orange),
        Meal(name: "Veggie Stir Fry", restaurant: "Panda Express", calories: 380,
             protein: 15, carbs: 48, fat: 14, mealType: .dinner,
             systemImage: "leaf.fill", accentColor: .green),
        Meal(name: "Egg & Cheese Bagel", restaurant: "Einstein Bros", calories: 410,
             protein: 22, carbs: 50, fat: 16, mealType: .breakfast,
             systemImage: "fork.knife", accentColor: .yellow),
        Meal(name: "Spicy Chicken Sandwich", restaurant: "Chick-fil-A", calories: 540,
             protein: 30, carbs: 48, fat: 26, mealType: .lunch,
             systemImage: "flame.fill", accentColor: .red),
    ]

    static let tips: [String] =
    [
        "💧 Drink a glass of water before each meal to stay hydrated and support digestion.",
        "🥗 Try to fill half your plate with vegetables for balanced nutrition.",
        "🕐 Eating at consistent times helps regulate your metabolism.",
        "🏃 A 10-minute walk after eating can help with digestion.",
        "😴 Quality sleep is just as important as diet for reaching your health goals.",
        "🧘 Mindful eating — chewing slowly and savoring food — can prevent overeating.",
    ]

    static let botResponses: [String] =
    [
        "Based on your goals, I'd recommend focusing on high-protein meals from Purple Greens or Lopes Training Table!",
        "Great question! For your dietary needs, try the Mediterranean Salad from Pita Jungle — it's packed with nutrients.",
        "I suggest spreading your meals evenly throughout the day. Have you tried the Protein Pancakes from Lopes Training Table for breakfast?",
        "Hydration is key! Aim for at least 8 glasses of water daily alongside your meal plan.",
        "For a post-workout meal, the Grilled Chicken Bowl from Purple Greens is an excellent choice with 38g of protein!",
        "Consider swapping sugary drinks for water or herbal tea — it can make a big difference over time.",
    ]
}
