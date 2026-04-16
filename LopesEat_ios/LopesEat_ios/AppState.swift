import SwiftUI
import Combine

enum AppScreen: Equatable
{
    case welcome
    case login
    case onboardingIntro
    case onboarding
    case loading
    case main
}

class AppState: ObservableObject
{
    @Published var currentScreen: AppScreen = .welcome
    @Published var currentUser: User? = nil
    @Published var hasCompletedOnboarding = false

    func login(user: User)
    {
        currentUser = user
        if hasCompletedOnboarding
        {
            navigateTo(.main)
        }
        else
        {
            navigateTo(.onboardingIntro)
        }
    }

    func completeOnboarding()
    {
        hasCompletedOnboarding = true
        navigateTo(.loading)
    }

    func finishLoading()
    {
        navigateTo(.main)
    }

    func logout()
    {
        currentUser = nil
        hasCompletedOnboarding = false
        navigateTo(.welcome)
    }

    func navigateTo(_ screen: AppScreen)
    {
        withAnimation(.easeInOut(duration: 0.35))
        {
            currentScreen = screen
        }
    }
}
