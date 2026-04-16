import SwiftUI

struct ProfileView: View
{
    @EnvironmentObject var appState: AppState
    @State private var showLogoutAlert = false

    private var user: User?
    {
        appState.currentUser
    }

    var body: some View
    {
        NavigationStack
        {
            ScrollView
            {
                VStack(spacing: 28)
                {
                    profileHeader
                    settingsSection
                    logoutButton
                }
                .padding(.vertical, 20)
            }
            .background(Theme.background)
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Log Out", isPresented: $showLogoutAlert)
            {
                Button("Cancel", role: .cancel) {}
                Button("Log Out", role: .destructive)
                {
                    appState.logout()
                }
            } message: {
                Text("Are you sure you want to log out?")
            }
        }
    }

    // MARK: - Header

    private var profileHeader: some View
    {
        VStack(spacing: 14)
        {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(Theme.primaryPurple.opacity(0.2))

            VStack(spacing: 4)
            {
                Text("\(user?.firstName ?? "Lope") \(user?.lastName ?? "")")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)

                Text(user?.email ?? "")
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
        .padding(.horizontal, 20)
    }

    // MARK: - Settings

    private var settingsSection: some View
    {
        VStack(spacing: 0)
        {
            settingsRow(icon: "person.fill", label: "Account", color: .blue)
            Divider().padding(.leading, 56)
            settingsRow(icon: "bell.fill", label: "Notifications", color: .orange)
            Divider().padding(.leading, 56)
            settingsRow(icon: "lock.fill", label: "Privacy", color: .green)
            Divider().padding(.leading, 56)
            settingsRow(icon: "questionmark.circle.fill", label: "Help & Support", color: .purple)
            Divider().padding(.leading, 56)
            settingsRow(icon: "info.circle.fill", label: "About LopesEat", color: Theme.textSecondary)
        }
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
        .padding(.horizontal, 20)
    }

    private func settingsRow(icon: String, label: String, color: Color) -> some View
    {
        HStack(spacing: 14)
        {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(color)
                .frame(width: 32, height: 32)

            Text(label)
                .font(.system(size: 16))
                .foregroundStyle(Theme.textPrimary)

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.progressTrack)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .contentShape(Rectangle())
    }

    // MARK: - Logout

    private var logoutButton: some View
    {
        Button
        {
            showLogoutAlert = true
        } label: {
            HStack
            {
                Image(systemName: "rectangle.portrait.and.arrow.right")
                    .font(.system(size: 16, weight: .medium))
                Text("Log Out")
                    .font(.system(size: 16, weight: .semibold))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(Theme.primaryPurple)
            .clipShape(Capsule())
        }
        .padding(.horizontal, 20)
    }
}

#Preview
{
    let state = AppState()
    let _ = state.currentUser = MockData.user

    ProfileView()
        .environmentObject(state)
}
