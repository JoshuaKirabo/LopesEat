import SwiftUI

struct LoadingView: View
{
    @EnvironmentObject var appState: AppState
    @State private var rotation = 0.0
    @State private var statusText = "Analyzing your preferences…"

    private let statuses =
    [
        "Analyzing your preferences…",
        "Finding the best meals for you…",
        "Building your personalized plan…",
        "Almost ready…",
    ]

    var body: some View
    {
        ZStack
        {
            Theme.primaryPurple
                .ignoresSafeArea()

            VStack(spacing: 32)
            {
                Image(systemName: "fork.knife.circle")
                    .font(.system(size: 64))
                    .foregroundStyle(.white)
                    .rotationEffect(.degrees(rotation))
                    .onAppear
                    {
                        withAnimation(.linear(duration: 2).repeatForever(autoreverses: false))
                        {
                            rotation = 360
                        }
                    }

                VStack(spacing: 12)
                {
                    Text(statusText)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(.white)
                        .animation(.easeInOut, value: statusText)

                    ProgressView()
                        .tint(.white)
                        .scaleEffect(1.2)
                }
            }
        }
        .onAppear
        {
            cycleStatuses()
        }
    }

    private func cycleStatuses()
    {
        for (i, status) in statuses.enumerated()
        {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 1.2)
            {
                withAnimation
                {
                    statusText = status
                }
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + Double(statuses.count) * 1.2)
        {
            appState.finishLoading()
        }
    }
}

#Preview
{
    LoadingView()
        .environmentObject(AppState())
}
