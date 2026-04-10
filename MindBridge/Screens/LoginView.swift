import SwiftUI

// MARK: - PANTALLA 2: LOGIN

struct LoginView: View {
    @EnvironmentObject var appState: AppState
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @State private var isLoading = false
    @State private var navigateToDashboard = false

    var body: some View {
        ZStack {
            AuthBackground()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    Spacer().frame(height: 80)

                    VStack(spacing: 24) {
                        // Título
                        HStack {
                            Text("Iniciar Sesión")
                                .font(.system(size: 32, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbDark)
                            Spacer()
                        }

                        // Campos
                        VStack(spacing: 12) {
                            AuthTextField(placeholder: "Correo electrónico", text: $email)
                            AuthTextField(placeholder: "Contraseña", text: $password, isSecure: true)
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

                        // Botón ingresar
                        Button(action: login) {
                            HStack {
                                if isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                        .scaleEffect(0.8)
                                } else {
                                    Text("Ingresar")
                                        .font(.system(size: 17, weight: .bold, design: .rounded))
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(Color.mbDark)
                            .foregroundColor(.white)
                            .cornerRadius(27)
                        }
                        .disabled(isLoading)

                        // Link a registro
                        NavigationLink(destination: RegisterView()) {
                            Text("¿No tienes cuenta? ")
                                .foregroundColor(Color.mbDark.opacity(0.6))
                            + Text("Regístrate")
                                .foregroundColor(Color.mbDark)
                                .bold()
                        }
                        .font(.system(size: 14))

                        Button("¿Olvidaste tu contraseña?") {}
                            .font(.system(size: 13))
                            .foregroundColor(Color.mbDark.opacity(0.4))
                    }
                    .padding(.horizontal, 32)

                    Spacer().frame(height: 60)
                }
            }
        }
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $navigateToDashboard) {
            MainTabView()
        }
    }

    func login() {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Por favor llena todos los campos"
            return
        }
        guard email.contains("@") else {
            errorMessage = "Ingresa un correo válido"
            return
        }
        isLoading = true
        errorMessage = ""
        // Simulación de autenticación (aquí conectarías Firebase)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            isLoading = false
            appState.userName = "Sofía"
            appState.isLoggedIn = true
            navigateToDashboard = true
        }
    }
}

#Preview {
    NavigationStack {
        LoginView()
    }
    .environmentObject(AppState())
}
