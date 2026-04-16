import SwiftUI

struct QuestionFlowView: View
{
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = OnboardingViewModel()

    var body: some View
    {
        ZStack
        {
            Theme.background
                .ignoresSafeArea()

            VStack(spacing: 0)
            {
                topBar
                progressBar

                ScrollView(showsIndicators: false)
                {
                    VStack(alignment: .leading, spacing: 24)
                    {
                        questionHeader
                        questionContent
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 100)
                }

                bottomBar
            }
        }
        .onAppear
        {
            viewModel.loadCurrentAnswer()
        }
        .onChange(of: viewModel.isComplete)
        { _, complete in
            if complete
            {
                appState.completeOnboarding()
            }
        }
    }

    // MARK: - Top bar

    private var topBar: some View
    {
        HStack
        {
            Button
            {
                if viewModel.isFirstQuestion
                {
                    appState.navigateTo(.onboardingIntro)
                }
                else
                {
                    viewModel.back()
                }
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(Theme.textPrimary)
            }

            Spacer()

            Text("\(viewModel.currentIndex + 1) of \(viewModel.totalQuestions)")
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(Theme.textSecondary)

            Spacer()

            Color.clear
                .frame(width: 28, height: 28)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
    }

    // MARK: - Progress bar

    private var progressBar: some View
    {
        GeometryReader
        { geo in
            ZStack(alignment: .leading)
            {
                Capsule()
                    .fill(Theme.progressTrack)
                    .frame(height: 4)

                Capsule()
                    .fill(Theme.primaryPurple)
                    .frame(width: geo.size.width * viewModel.progress, height: 4)
                    .animation(.easeInOut(duration: 0.3), value: viewModel.progress)
            }
        }
        .frame(height: 4)
        .padding(.horizontal, 24)
    }

    // MARK: - Question header

    private var questionHeader: some View
    {
        VStack(alignment: .leading, spacing: 8)
        {
            Text(viewModel.currentQuestion.title)
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
                .id(viewModel.currentIndex)

            if !viewModel.currentQuestion.subtitle.isEmpty
            {
                Text(viewModel.currentQuestion.subtitle)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
    }

    // MARK: - Question content (switches on type)

    @ViewBuilder
    private var questionContent: some View
    {
        switch viewModel.currentQuestion.type
        {
        case .singleSelect:
            SingleSelectQuestionView()
                .environmentObject(viewModel)
        case .multiSelect:
            MultiSelectQuestionView()
                .environmentObject(viewModel)
        case .mealsPerDay:
            MealsPerDayQuestionView()
                .environmentObject(viewModel)
        case .heightInput:
            HeightInputQuestionView()
                .environmentObject(viewModel)
        case .weightInput:
            WeightInputQuestionView()
                .environmentObject(viewModel)
        case .goalWeightInput:
            GoalWeightInputQuestionView()
                .environmentObject(viewModel)
        }
    }

    // MARK: - Bottom bar

    private var bottomBar: some View
    {
        VStack(spacing: 0)
        {
            Divider()

            Button
            {
                viewModel.next()
            } label: {
                Text(viewModel.isLastQuestion ? "Generate Meal Plan" : "Next")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(viewModel.canProceed ? Theme.primaryPurple : Theme.primaryPurple.opacity(0.35))
                    .clipShape(Capsule())
            }
            .disabled(!viewModel.canProceed)
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
            .background(Theme.background)
        }
    }
}

#Preview
{
    QuestionFlowView()
        .environmentObject(AppState())
}
