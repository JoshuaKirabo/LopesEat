import SwiftUI

struct OnboardingIntroView: View
{
    @EnvironmentObject var appState: AppState
    @State private var visibleMessages: [Int] = []
    @State private var showButton = false

    private let messages =
    [
        "Hi there! 👋",
        "I'm Lopes, your personal nutrition assistant.",
        "I'm going to ask you a few quick questions to personalize your experience.",
        "It'll only take a couple minutes — let's go!",
    ]

    var body: some View
    {
        ZStack
        {
            Theme.background
                .ignoresSafeArea()

            VStack(spacing: 0)
            {
                Spacer()

                VStack(alignment: .leading, spacing: 16)
                {
                    ForEach(Array(messages.enumerated()), id: \.offset)
                    { index, message in
                        if visibleMessages.contains(index)
                        {
                            messageBubble(message)
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                        }
                    }
                }
                .padding(.horizontal, 28)

                Spacer()

                if showButton
                {
                    Button
                    {
                        appState.navigateTo(.onboarding)
                    } label: {
                        Text("Let's Begin")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(Theme.primaryPurple)
                            .clipShape(Capsule())
                    }
                    .padding(.horizontal, 28)
                    .padding(.bottom, 48)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
        .onAppear
        {
            animateMessages()
        }
    }

    private func messageBubble(_ text: String) -> some View
    {
        Text(text)
            .font(.system(size: 18, weight: .medium))
            .foregroundStyle(Theme.textPrimary)
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
    }

    private func animateMessages()
    {
        for i in messages.indices
        {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.7)
            {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.8))
                {
                    visibleMessages.append(i)
                }
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + Double(messages.count) * 0.7 + 0.3)
        {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.8))
            {
                showButton = true
            }
        }
    }
}

#Preview
{
    OnboardingIntroView()
        .environmentObject(AppState())
}
