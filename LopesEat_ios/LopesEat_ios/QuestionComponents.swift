import SwiftUI

// MARK: - Single Select

struct SingleSelectQuestionView: View
{
    @EnvironmentObject var viewModel: OnboardingViewModel

    var body: some View
    {
        VStack(spacing: 12)
        {
            ForEach(viewModel.currentQuestion.options)
            { option in
                let isSelected = viewModel.selectedSingle == option.id

                Button
                {
                    withAnimation(.easeInOut(duration: 0.2))
                    {
                        viewModel.selectedSingle = option.id
                    }
                } label: {
                    HStack(spacing: 14)
                    {
                        if !option.emoji.isEmpty
                        {
                            Text(option.emoji)
                                .font(.system(size: 24))
                        }

                        VStack(alignment: .leading, spacing: 2)
                        {
                            Text(option.label)
                                .font(.system(size: 17, weight: .medium))
                                .foregroundStyle(Theme.textPrimary)

                            if !option.subtitle.isEmpty
                            {
                                Text(option.subtitle)
                                    .font(.system(size: 13))
                                    .foregroundStyle(Theme.textSecondary)
                            }
                        }

                        Spacer()

                        Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                            .font(.system(size: 22))
                            .foregroundStyle(isSelected ? Theme.primaryPurple : Theme.progressTrack)
                    }
                    .padding(16)
                    .background(isSelected ? Theme.chipSelected : Theme.card)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(isSelected ? Theme.chipSelectedBorder : Color.clear, lineWidth: 2)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .shadow(color: .black.opacity(0.03), radius: 3, y: 1)
                }
            }
        }
    }
}

// MARK: - Multi Select

struct MultiSelectQuestionView: View
{
    @EnvironmentObject var viewModel: OnboardingViewModel

    private var filteredOptions: [QuestionOption]
    {
        let opts = viewModel.currentQuestion.options
        if viewModel.searchText.isEmpty { return opts }
        return opts.filter
        {
            $0.label.localizedCaseInsensitiveContains(viewModel.searchText)
        }
    }

    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View
    {
        VStack(spacing: 16)
        {
            if viewModel.currentQuestion.searchable
            {
                HStack(spacing: 10)
                {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(Theme.textSecondary)
                    TextField("Search…", text: $viewModel.searchText)
                        .autocorrectionDisabled()
                }
                .padding(12)
                .background(Theme.chipDefault)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            if viewModel.currentQuestion.hasNoneOption
            {
                noneToggle
            }

            LazyVGrid(columns: columns, spacing: 10)
            {
                ForEach(filteredOptions)
                { option in
                    chipButton(option)
                }
            }
        }
    }

    private var noneToggle: some View
    {
        let isNone = viewModel.selectedMulti.contains("none")

        return Button
        {
            withAnimation(.easeInOut(duration: 0.2))
            {
                viewModel.toggleMultiOption("none")
            }
        } label: {
            HStack
            {
                Text("None of these")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                Image(systemName: isNone ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 22))
                    .foregroundStyle(isNone ? Theme.primaryPurple : Theme.progressTrack)
            }
            .padding(14)
            .background(isNone ? Theme.chipSelected : Theme.card)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(isNone ? Theme.chipSelectedBorder : Color.clear, lineWidth: 2)
            )
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .shadow(color: .black.opacity(0.03), radius: 3, y: 1)
        }
    }

    private func chipButton(_ option: QuestionOption) -> some View
    {
        let isSelected = viewModel.selectedMulti.contains(option.id)

        return Button
        {
            withAnimation(.easeInOut(duration: 0.2))
            {
                viewModel.toggleMultiOption(option.id)
            }
        } label: {
            HStack(spacing: 6)
            {
                Text(option.label)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Theme.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)

                if isSelected
                {
                    Image(systemName: "checkmark")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(Theme.primaryPurple)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .padding(.horizontal, 10)
            .background(isSelected ? Theme.chipSelected : Theme.chipDefault)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Theme.chipSelectedBorder : Color.clear, lineWidth: 2)
            )
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

// MARK: - Meals Per Day

struct MealsPerDayQuestionView: View
{
    @EnvironmentObject var viewModel: OnboardingViewModel
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View
    {
        LazyVGrid(columns: columns, spacing: 16)
        {
            ForEach(viewModel.currentQuestion.options)
            { option in
                let isSelected = viewModel.selectedSingle == option.id

                Button
                {
                    withAnimation(.easeInOut(duration: 0.2))
                    {
                        viewModel.selectedSingle = option.id
                    }
                } label: {
                    VStack(spacing: 8)
                    {
                        Text(option.label)
                            .font(.system(size: 40, weight: .bold, design: .rounded))
                            .foregroundStyle(isSelected ? Theme.primaryPurple : Theme.textPrimary)

                        Text("meals")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(Theme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 120)
                    .background(isSelected ? Theme.chipSelected : Theme.card)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(isSelected ? Theme.chipSelectedBorder : Color.clear, lineWidth: 2)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
                }
            }
        }
    }
}

// MARK: - Height Input

struct HeightInputQuestionView: View
{
    @EnvironmentObject var viewModel: OnboardingViewModel

    var body: some View
    {
        VStack(spacing: 24)
        {
            HStack(spacing: 24)
            {
                VStack(spacing: 8)
                {
                    Text("Feet")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(Theme.textSecondary)

                    Picker("Feet", selection: $viewModel.heightFeet)
                    {
                        ForEach(3...8, id: \.self)
                        { ft in
                            Text("\(ft) ft").tag(ft)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                VStack(spacing: 8)
                {
                    Text("Inches")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(Theme.textSecondary)

                    Picker("Inches", selection: $viewModel.heightInches)
                    {
                        ForEach(0...11, id: \.self)
                        { inch in
                            Text("\(inch) in").tag(inch)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding()
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.04), radius: 4, y: 2)

            let cm = Int(Double(viewModel.heightFeet * 12 + viewModel.heightInches) * 2.54)
            Text("\(viewModel.heightFeet)′ \(viewModel.heightInches)″  —  \(cm) cm")
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(Theme.textSecondary)
        }
    }
}

// MARK: - Weight Input

struct WeightInputQuestionView: View
{
    @EnvironmentObject var viewModel: OnboardingViewModel
    @FocusState private var isFocused: Bool

    var body: some View
    {
        VStack(spacing: 24)
        {
            HStack(alignment: .firstTextBaseline, spacing: 8)
            {
                TextField("150", text: $viewModel.weightText)
                    .keyboardType(.numberPad)
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)
                    .focused($isFocused)
                    .frame(maxWidth: 180)

                Text("lbs")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(.vertical, 24)
            .frame(maxWidth: .infinity)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.04), radius: 4, y: 2)

            if let bmi = viewModel.bmi
            {
                VStack(spacing: 6)
                {
                    Text("BMI: \(bmi, specifier: "%.1f")")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(viewModel.bmiColor)

                    Text(viewModel.bmiCategory)
                        .font(.system(size: 15))
                        .foregroundStyle(Theme.textSecondary)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(viewModel.bmiColor.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
        }
        .onAppear { isFocused = true }
    }
}

// MARK: - Goal Weight Input

struct GoalWeightInputQuestionView: View
{
    @EnvironmentObject var viewModel: OnboardingViewModel
    @FocusState private var isFocused: Bool

    var body: some View
    {
        VStack(spacing: 24)
        {
            HStack(alignment: .firstTextBaseline, spacing: 8)
            {
                TextField("140", text: $viewModel.goalWeightText)
                    .keyboardType(.numberPad)
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)
                    .focused($isFocused)
                    .frame(maxWidth: 180)

                Text("lbs")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(.vertical, 24)
            .frame(maxWidth: .infinity)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.04), radius: 4, y: 2)

            if !viewModel.goalWeightFeedback.isEmpty
            {
                Text(viewModel.goalWeightFeedback)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(Theme.primaryPurple)
                    .multilineTextAlignment(.center)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Theme.primaryPurple.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
        }
        .onAppear { isFocused = true }
    }
}
