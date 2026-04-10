import SwiftUI

// MARK: - PANTALLA 4: ONBOARDING

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState
    @State private var nameInput = ""
    @State private var currentPage = 0
    @State private var navigateToDashboard = false

    private let pages: [OnboardingPage] = [
        OnboardingPage(emoji: "👋", title: "¡Hola! ¿Cómo te llamas?",
                       subtitle: "Personaliza tu experiencia. MindBridge se adaptará a ti desde el primer día.",
                       showNameField: true),
        OnboardingPage(emoji: "🧠", title: "Registra tus emociones",
                       subtitle: "Escribe o habla cómo te sientes. La IA detectará tus emociones y te dará apoyo empático.",
                       showNameField: false),
        OnboardingPage(emoji: "🌿", title: "Tu bienestar, prioridad",
                       subtitle: "Respiración, meditación y organización adaptada a tu estado emocional del día.",
                       showNameField: false),
    ]

    var body: some View {
        ZStack {
            CreamBackground()

            // Blob decorativo
            Circle()
                .fill(Color.mbPink)
                .frame(width: 200, height: 200)
                .offset(x: 100, y: -160)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                // Contenido de la página
                VStack(spacing: 20) {
                    Text(pages[currentPage].emoji)
                        .font(.system(size: 56))
                        .frame(width: 100, height: 100)
                        .background(Color.mbSoftPink)
                        .clipShape(Circle())

                    Text(pages[currentPage].title)
                        .font(.system(size: 26, weight: .black, design: .rounded))
                        .foregroundColor(Color.mbDark)
                        .multilineTextAlignment(.center)

                    Text(pages[currentPage].subtitle)
                        .font(.system(size: 14))
                        .foregroundColor(Color.mbDark.opacity(0.55))
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .padding(.horizontal, 16)

                    if pages[currentPage].showNameField {
                        TextField("Tu nombre...", text: $nameInput)
                            .padding(14)
                            .background(Color.white)
                            .cornerRadius(14)
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.mbMidPink.opacity(0.3), lineWidth: 1.5)
                            )
                            .font(.system(size: 15))
                    }
                }
                .padding(.horizontal, 36)
                .animation(.easeInOut(duration: 0.3), value: currentPage)

                // Indicadores de página
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { i in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(i == currentPage ? Color.mbOrange : Color.gray.opacity(0.25))
                            .frame(width: i == currentPage ? 24 : 8, height: 8)
                            .animation(.spring(response: 0.4), value: currentPage)
                    }
                }
                .padding(.top, 28)

                Spacer()

                // Botón continuar / comenzar
                Button(action: nextPage) {
                    Text(currentPage < pages.count - 1 ? "Continuar →" : "¡Comenzar!")
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(Color.mbOrange)
                        .foregroundColor(.white)
                        .cornerRadius(27)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 52)
            }
        }
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $navigateToDashboard) {
            MainTabView()
        }
    }

    func nextPage() {
        if currentPage == 0 && !nameInput.isEmpty {
            appState.userName = nameInput
        }
        if currentPage < pages.count - 1 {
            withAnimation { currentPage += 1 }
        } else {
            navigateToDashboard = true
        }
    }
}

struct OnboardingPage {
    let emoji: String
    let title: String
    let subtitle: String
    let showNameField: Bool
}

#Preview {
    NavigationStack {
        OnboardingView()
    }
    .environmentObject(AppState())
}
