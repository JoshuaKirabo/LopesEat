//
//  ContentView.swift
//  LopesEat_ios
//
//  Created by Joshua Kirabo on 4/15/26.
//

import SwiftUI

struct ContentView: View
{
    @StateObject private var appState = AppState()

    var body: some View
    {
        ZStack
        {
            Theme.background
                .ignoresSafeArea()

            switch appState.currentScreen
            {
            case .welcome:
                WelcomeView()
                    .transition(.opacity)
            case .login:
                LoginView()
                    .transition(.move(edge: .trailing).combined(with: .opacity))
            case .onboardingIntro:
                OnboardingIntroView()
                    .transition(.move(edge: .trailing).combined(with: .opacity))
            case .onboarding:
                QuestionFlowView()
                    .transition(.move(edge: .trailing).combined(with: .opacity))
            case .loading:
                LoadingView()
                    .transition(.opacity)
            case .main:
                MainTabView()
                    .transition(.opacity)
            }
        }
        .environmentObject(appState)
        .animation(.easeInOut(duration: 0.35), value: appState.currentScreen)
    }
}

#Preview
{
    ContentView()
}
