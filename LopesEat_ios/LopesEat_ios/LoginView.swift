import SwiftUI

struct LoginView: View
{
    @EnvironmentObject var appState: AppState
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @State private var isLoading = false
    @FocusState private var focusedField: Field?

    private enum Field { case email, password }

    var body: some View
    {
        ZStack
        {
            Theme.background
                .ignoresSafeArea()

            ScrollView
            {
                VStack(spacing: 32)
                {
                    header
                    inputFields
                    signInButton
                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 28)
                .padding(.top, 60)
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }

    // MARK: - Header

    private var header: some View
    {
        VStack(spacing: 12)
        {
            Button
            {
                appState.navigateTo(.welcome)
            } label: {
                HStack
                {
                    Image(systemName: "chevron.left")
                    Spacer()
                }
                .foregroundStyle(Theme.textPrimary)
            }

            VStack(spacing: 8)
            {
                Image(systemName: "fork.knife.circle.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(Theme.primaryPurple)

                Text("Welcome Back")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)

                Text("Sign in with your GCU credentials")
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
    }

    // MARK: - Input Fields

    private var inputFields: some View
    {
        VStack(spacing: 16)
        {
            VStack(alignment: .leading, spacing: 6)
            {
                Text("Email")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)

                TextField("you@my.gcu.edu", text: $email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .focused($focusedField, equals: .email)
                    .padding()
                    .background(Theme.chipDefault)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            VStack(alignment: .leading, spacing: 6)
            {
                Text("Password")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)

                SecureField("Enter your password", text: $password)
                    .textContentType(.password)
                    .focused($focusedField, equals: .password)
                    .padding()
                    .background(Theme.chipDefault)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            if !errorMessage.isEmpty
            {
                Text(errorMessage)
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.danger)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }

    // MARK: - Sign In

    private var signInButton: some View
    {
        Button
        {
            attemptLogin()
        } label: {
            HStack(spacing: 8)
            {
                if isLoading
                {
                    ProgressView()
                        .tint(.white)
                }
                Text(isLoading ? "Signing In…" : "Sign In")
                    .font(.system(size: 18, weight: .semibold))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(isFormValid ? Theme.primaryPurple : Theme.primaryPurple.opacity(0.4))
            .clipShape(Capsule())
        }
        .disabled(!isFormValid || isLoading)
    }

    // MARK: - Logic

    private var isFormValid: Bool
    {
        !email.trimmingCharacters(in: .whitespaces).isEmpty &&
        !password.isEmpty &&
        email.lowercased().contains("@my.gcu.edu")
    }

    private func attemptLogin()
    {
        focusedField = nil
        errorMessage = ""
        isLoading = true

        let trimmed = email.trimmingCharacters(in: .whitespaces).lowercased()
        guard trimmed.hasSuffix("@my.gcu.edu")
        else
        {
            errorMessage = "Please use your GCU email (@my.gcu.edu)"
            isLoading = false
            return
        }

        // Simulated login — hardcoded for now
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2)
        {
            let user = User(
                id: UUID().uuidString,
                firstName: nameFromEmail(trimmed),
                lastName: "",
                email: trimmed,
                gender: .male
            )
            isLoading = false
            appState.login(user: user)
        }
    }

    private func nameFromEmail(_ email: String) -> String
    {
        let prefix = email.components(separatedBy: "@").first ?? "Lope"
        let cleaned = prefix.replacingOccurrences(of: ".", with: " ")
            .replacingOccurrences(of: "_", with: " ")
        return cleaned.capitalized.components(separatedBy: " ").first ?? "Lope"
    }
}

#Preview
{
    LoginView()
        .environmentObject(AppState())
}
