import SwiftUI

struct WelcomeView: View
{
    @EnvironmentObject var appState: AppState
    @State private var logoScale = 0.8
    @State private var logoOpacity = 0.0

    var body: some View
    {
        ZStack
        {
            LinearGradient(
                colors: [Theme.primaryPurple, Theme.darkPurple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0)
            {
                Spacer()

                VStack(spacing: 16)
                {
                    Image(systemName: "fork.knife.circle.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.white)
                        .scaleEffect(logoScale)
                        .opacity(logoOpacity)

                    Text("LopesEat")
                        .font(.system(size: 44, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Text("Your personal nutrition guide at GCU")
                        .font(.system(size: 17))
                        .foregroundStyle(.white.opacity(0.85))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }

                Spacer()

                VStack(spacing: 16)
                {
                    Button
                    {
                        appState.navigateTo(.login)
                    } label: {
                        Text("Get Started")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(Theme.primaryPurple)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(.white)
                            .clipShape(Capsule())
                    }

                    Button
                    {
                        appState.navigateTo(.login)
                    } label: {
                        Text("I already have an account")
                            .font(.system(size: 16))
                            .foregroundStyle(.white.opacity(0.9))
                    }
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 60)
            }
        }
        .onAppear
        {
            withAnimation(.easeOut(duration: 0.8))
            {
                logoScale = 1.0
                logoOpacity = 1.0
            }
        }
    }
}

#Preview
{
    WelcomeView()
        .environmentObject(AppState())
}
