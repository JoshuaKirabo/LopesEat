import SwiftUI
import Combine

class OnboardingViewModel: ObservableObject
{
    @Published var currentIndex = 0
    @Published var answers: [Int: AnswerValue] = [:]
    @Published var isComplete = false

    // Transient state for the active question
    @Published var selectedSingle: String? = nil
    @Published var selectedMulti: Set<String> = []
    @Published var searchText = ""
    @Published var heightFeet = 5
    @Published var heightInches = 7
    @Published var weightText = ""
    @Published var goalWeightText = ""

    let questions: [Question] = OnboardingViewModel.allQuestions

    var currentQuestion: Question { questions[currentIndex] }
    var totalQuestions: Int { questions.count }
    var progress: Double { Double(currentIndex + 1) / Double(totalQuestions) }
    var isLastQuestion: Bool { currentIndex == totalQuestions - 1 }
    var isFirstQuestion: Bool { currentIndex == 0 }

    // MARK: - BMI

    var bmi: Double?
    {
        guard let weight = Double(weightText), weight > 0 else { return nil }

        let ft: Int
        let inch: Int
        if case .height(let f, let i) = answers[10]
        {
            ft = f
            inch = i
        }
        else
        {
            ft = heightFeet
            inch = heightInches
        }

        let totalInches = Double(ft * 12 + inch)
        guard totalInches > 0 else { return nil }
        return (weight / (totalInches * totalInches)) * 703
    }

    var bmiCategory: String
    {
        guard let bmi else { return "" }
        switch bmi
        {
        case ..<18.5:  return "Underweight"
        case 18.5..<25: return "Normal"
        case 25..<30:   return "Overweight"
        default:        return "Obese"
        }
    }

    var bmiColor: Color
    {
        guard let bmi else { return Theme.textSecondary }
        switch bmi
        {
        case ..<18.5:  return Theme.warning
        case 18.5..<25: return Theme.success
        case 25..<30:   return Theme.warning
        default:        return Theme.danger
        }
    }

    // MARK: - Goal weight feedback

    var currentWeightLbs: Double?
    {
        if case .weight(let lbs) = answers[11] { return lbs }
        return Double(weightText)
    }

    var goalWeightFeedback: String
    {
        guard let goal = Double(goalWeightText), goal > 0,
              let current = currentWeightLbs, current > 0
        else { return "" }

        let diff = goal - current
        if abs(diff) < 5
        {
            return "You're already close to your goal! 🎯"
        }
        else if diff < -30
        {
            return "That's an ambitious goal — we'll help you get there! 💪"
        }
        else if diff < 0
        {
            return "A healthy and achievable target! 🎯"
        }
        else if diff > 30
        {
            return "We'll help you build up sustainably! 💪"
        }
        else
        {
            return "Great goal! Let's make it happen! ✨"
        }
    }

    // MARK: - Validation

    var canProceed: Bool
    {
        switch currentQuestion.type
        {
        case .singleSelect, .mealsPerDay:
            return selectedSingle != nil
        case .multiSelect:
            return !selectedMulti.isEmpty
        case .heightInput:
            return heightFeet >= 3 && heightFeet <= 8
        case .weightInput:
            guard let w = Double(weightText) else { return false }
            return w >= 60 && w <= 600
        case .goalWeightInput:
            guard let w = Double(goalWeightText) else { return false }
            return w >= 60 && w <= 600
        }
    }

    // MARK: - Navigation

    func saveCurrentAnswer()
    {
        let q = currentQuestion
        switch q.type
        {
        case .singleSelect, .mealsPerDay:
            if let s = selectedSingle
            {
                answers[q.id] = .single(s)
            }
        case .multiSelect:
            if !selectedMulti.isEmpty
            {
                answers[q.id] = .multi(selectedMulti)
            }
        case .heightInput:
            answers[q.id] = .height(feet: heightFeet, inches: heightInches)
        case .weightInput:
            if let w = Double(weightText)
            {
                answers[q.id] = .weight(lbs: w)
            }
        case .goalWeightInput:
            if let w = Double(goalWeightText)
            {
                answers[q.id] = .goalWeight(lbs: w)
            }
        }
    }

    func loadCurrentAnswer()
    {
        searchText = ""
        guard let answer = answers[currentQuestion.id]
        else
        {
            selectedSingle = nil
            selectedMulti = []
            return
        }

        switch answer
        {
        case .single(let value):
            selectedSingle = value
            selectedMulti = []
        case .multi(let values):
            selectedMulti = values
            selectedSingle = nil
        case .height(let ft, let inch):
            heightFeet = ft
            heightInches = inch
        case .weight(let lbs):
            weightText = String(format: "%.0f", lbs)
        case .goalWeight(let lbs):
            goalWeightText = String(format: "%.0f", lbs)
        }
    }

    func next()
    {
        saveCurrentAnswer()
        if currentIndex < totalQuestions - 1
        {
            withAnimation(.easeInOut(duration: 0.3))
            {
                currentIndex += 1
            }
            loadCurrentAnswer()
        }
        else
        {
            isComplete = true
        }
    }

    func back()
    {
        saveCurrentAnswer()
        if currentIndex > 0
        {
            withAnimation(.easeInOut(duration: 0.3))
            {
                currentIndex -= 1
            }
            loadCurrentAnswer()
        }
    }

    func reset()
    {
        currentIndex = 0
        answers = [:]
        selectedSingle = nil
        selectedMulti = []
        searchText = ""
        heightFeet = 5
        heightInches = 7
        weightText = ""
        goalWeightText = ""
        isComplete = false
    }

    // MARK: - Multi-select helpers

    func toggleMultiOption(_ id: String)
    {
        if id == "none"
        {
            selectedMulti = ["none"]
        }
        else
        {
            selectedMulti.remove("none")
            if selectedMulti.contains(id)
            {
                selectedMulti.remove(id)
            }
            else
            {
                selectedMulti.insert(id)
            }
        }
    }

    // MARK: - 12 Questions

    static let allQuestions: [Question] =
    [
        Question(
            id: 1,
            title: "What is your dieting goal?",
            type: .singleSelect,
            options:
            [
                QuestionOption(id: "gain_muscle", label: "Gain Muscle", emoji: "💪"),
                QuestionOption(id: "weight_loss", label: "Weight Loss", emoji: "🔥"),
                QuestionOption(id: "healthy_living", label: "Healthy Living", emoji: "🥗"),
            ]
        ),
        Question(
            id: 2,
            title: "How would you describe your physical build?",
            type: .singleSelect,
            options:
            [
                QuestionOption(id: "slender", label: "Slender", subtitle: "Thin frame, lean build"),
                QuestionOption(id: "medium", label: "Medium", subtitle: "Average, proportional build"),
                QuestionOption(id: "stocky", label: "Stocky", subtitle: "Broad, solid frame"),
                QuestionOption(id: "heavy", label: "Heavy", subtitle: "Larger, fuller frame"),
            ]
        ),
        Question(
            id: 3,
            title: "How active are you during the day?",
            type: .singleSelect,
            options:
            [
                QuestionOption(id: "very_active", label: "Very Active", emoji: "🏃",
                               subtitle: "Exercise daily, active job"),
                QuestionOption(id: "moderately_active", label: "Moderately Active", emoji: "🚶",
                               subtitle: "Exercise 3–4× per week"),
                QuestionOption(id: "lightly_active", label: "Lightly Active", emoji: "🧘",
                               subtitle: "Occasional exercise"),
                QuestionOption(id: "sedentary", label: "Sedentary", emoji: "🪑",
                               subtitle: "Little to no exercise"),
            ]
        ),
        Question(
            id: 4,
            title: "How often do you exercise?",
            type: .singleSelect,
            options:
            [
                QuestionOption(id: "almost_every_day", label: "Almost Every Day", emoji: "🏋️"),
                QuestionOption(id: "several_times_week", label: "Several Times a Week", emoji: "💪"),
                QuestionOption(id: "several_times_month", label: "Several Times a Month", emoji: "🚶"),
                QuestionOption(id: "never", label: "Never", emoji: "❌"),
            ]
        ),
        Question(
            id: 5,
            title: "Do you have any dietary restrictions?",
            subtitle: "Select all that apply",
            type: .multiSelect,
            options:
            [
                QuestionOption(id: "vegetarian", label: "Vegetarian"),
                QuestionOption(id: "vegan", label: "Vegan"),
                QuestionOption(id: "pescatarian", label: "Pescatarian"),
                QuestionOption(id: "flexitarian", label: "Flexitarian"),
                QuestionOption(id: "ketogenic", label: "Ketogenic"),
                QuestionOption(id: "paleo", label: "Paleolithic"),
                QuestionOption(id: "mediterranean", label: "Mediterranean"),
                QuestionOption(id: "gluten_free", label: "Gluten-Free"),
                QuestionOption(id: "low_carb", label: "Low Carb"),
                QuestionOption(id: "dairy_free", label: "Dairy-Free"),
                QuestionOption(id: "halal", label: "Halal"),
                QuestionOption(id: "kosher", label: "Kosher"),
            ],
            searchable: true,
            hasNoneOption: true
        ),
        Question(
            id: 6,
            title: "Are you allergic to any of these?",
            subtitle: "Select all that apply",
            type: .multiSelect,
            options:
            [
                QuestionOption(id: "peanuts", label: "Peanuts"),
                QuestionOption(id: "tree_nuts", label: "Tree Nuts"),
                QuestionOption(id: "milk", label: "Milk / Dairy"),
                QuestionOption(id: "eggs", label: "Eggs"),
                QuestionOption(id: "wheat", label: "Wheat / Gluten"),
                QuestionOption(id: "soy", label: "Soy"),
                QuestionOption(id: "fish", label: "Fish"),
                QuestionOption(id: "shellfish", label: "Shellfish"),
                QuestionOption(id: "sesame", label: "Sesame"),
                QuestionOption(id: "corn", label: "Corn"),
            ],
            searchable: true,
            hasNoneOption: true
        ),
        Question(
            id: 7,
            title: "Do you have any medical conditions?",
            subtitle: "Select all that apply",
            type: .multiSelect,
            options:
            [
                QuestionOption(id: "type1_diabetes", label: "Type 1 Diabetes"),
                QuestionOption(id: "type2_diabetes", label: "Type 2 Diabetes"),
                QuestionOption(id: "hypertension", label: "Hypertension"),
                QuestionOption(id: "high_cholesterol", label: "High Cholesterol"),
                QuestionOption(id: "celiac", label: "Celiac Disease"),
                QuestionOption(id: "ibs", label: "IBS"),
                QuestionOption(id: "gerd", label: "GERD / Acid Reflux"),
                QuestionOption(id: "lactose_intolerance", label: "Lactose Intolerance"),
                QuestionOption(id: "kidney_disease", label: "Kidney Disease"),
                QuestionOption(id: "heart_disease", label: "Heart Disease"),
            ],
            searchable: true,
            hasNoneOption: true
        ),
        Question(
            id: 8,
            title: "Which campus restaurants would you like to exclude?",
            subtitle: "We won't suggest meals from these",
            type: .multiSelect,
            options:
            [
                QuestionOption(id: "arena_cafe", label: "Arena Café"),
                QuestionOption(id: "canon_49", label: "Cañón 49"),
                QuestionOption(id: "canyon_pizza", label: "Canyon Pizza"),
                QuestionOption(id: "chick_fil_a", label: "Chick-fil-A"),
                QuestionOption(id: "einstein", label: "Einstein Bros Bagels"),
                QuestionOption(id: "fresh_fusion", label: "Fresh Fusion"),
                QuestionOption(id: "gcbc", label: "GCBC"),
                QuestionOption(id: "havoc_house", label: "Havoc House"),
                QuestionOption(id: "herd_stop", label: "Herd Stop"),
                QuestionOption(id: "jimmy_johns", label: "Jimmy John's"),
                QuestionOption(id: "kaminari", label: "Kaminari"),
                QuestionOption(id: "lopes_training_table", label: "Lopes Training Table"),
                QuestionOption(id: "lopacellis", label: "Lopacelli's"),
                QuestionOption(id: "nekter", label: "Nekter Juice Bar"),
                QuestionOption(id: "panda", label: "Panda Express"),
                QuestionOption(id: "panera", label: "Panera Bread"),
                QuestionOption(id: "pita_jungle", label: "Pita Jungle"),
                QuestionOption(id: "purple_greens", label: "Purple Greens"),
                QuestionOption(id: "quad_kitchen", label: "Quad Kitchen"),
                QuestionOption(id: "qdoba", label: "Qdoba"),
                QuestionOption(id: "subway", label: "Subway"),
                QuestionOption(id: "sweet_disciple", label: "Sweet Disciple"),
                QuestionOption(id: "taco_bell", label: "Taco Bell"),
                QuestionOption(id: "taco_thunder", label: "Taco Thunder"),
                QuestionOption(id: "habit_burger", label: "The Habit Burger"),
            ],
            searchable: true,
            hasNoneOption: true
        ),
        Question(
            id: 9,
            title: "How many meals per day do you want?",
            type: .mealsPerDay,
            options:
            [
                QuestionOption(id: "2", label: "2", emoji: "🍽️"),
                QuestionOption(id: "3", label: "3", emoji: "🍽️"),
                QuestionOption(id: "4", label: "4", emoji: "🍽️"),
                QuestionOption(id: "5", label: "5", emoji: "🍽️"),
            ]
        ),
        Question(
            id: 10,
            title: "How tall are you?",
            type: .heightInput
        ),
        Question(
            id: 11,
            title: "What is your current weight?",
            type: .weightInput
        ),
        Question(
            id: 12,
            title: "What is your goal weight?",
            subtitle: "We'll help you get there!",
            type: .goalWeightInput
        ),
    ]
}
