import SwiftUI

// MARK: - PANTALLA 3: REGISTRO

struct RegisterView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var errorMessage = ""
    @State private var navigateToOnboarding = false

    var body: some View {
        ZStack {
            AuthBackground()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    Spacer().frame(height: 70)

                    VStack(spacing: 22) {
                        // Header con back
                        HStack(spacing: 12) {
                            Button(action: { dismiss() }) {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color.mbDark)
                                    .frame(width: 38, height: 38)
                                    .background(Color.white.opacity(0.7))
                                    .cornerRadius(12)
                            }
                            Text("Crear Cuenta")
                                .font(.system(size: 30, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbDark)
                            Spacer()
                        }

                        // Campos
                        VStack(spacing: 11) {
                            AuthTextField(placeholder: "Nombre completo", text: $fullName)
                            AuthTextField(placeholder: "Correo electrónico", text: $email)
                            AuthTextField(placeholder: "Contraseña (mín. 6 caracteres)", text: $password, isSecure: true)
                            AuthTextField(placeholder: "Confirmar contraseña", text: $confirmPassword, isSecure: true)
                        }

                        // Error
                        if !errorMessage.isEmpty {
                            HStack {
                                Image(systemName: "exclamationmark.circle.fill")
                                Text(errorMessage)
                                    .font(.footnote)
                            }
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }

                        // Botón registrarse
                        Button(action: register) {
                            Text("Registrarse")
                                .font(.system(size: 17, weight: .bold, design: .rounded))
                                .frame(maxWidth: .infinity)
                                .frame(height: 54)
                                .background(Color.mbDark)
                                .foregroundColor(.white)
                                .cornerRadius(27)
                        }

                        // Términos
                        Text("Al registrarte aceptas nuestros Términos de Uso y Política de Privacidad")
                            .font(.system(size: 11))
                            .foregroundColor(Color.mbDark.opacity(0.4))
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal, 32)

                    Spacer().frame(height: 60)
                }
            }
        }
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $navigateToOnboarding) {
            OnboardingView()
        }
    }

    func register() {
        guard !fullName.isEmpty, !email.isEmpty, !password.isEmpty, !confirmPassword.isEmpty else {
            errorMessage = "Llena todos los campos"
            return
        }
        guard password.count >= 6 else {
            errorMessage = "La contraseña debe tener al menos 6 caracteres"
            return
        }
        guard password == confirmPassword else {
            errorMessage = "Las contraseñas no coinciden"
            return
        }
        // Aquí conectarías Firebase Auth: Auth.auth().createUser(...)
        appState.userName = fullName.components(separatedBy: " ").first ?? fullName
        navigateToOnboarding = true
    }
}

#Preview {
    NavigationStack {
        RegisterView()
    }
    .environmentObject(AppState())
}
