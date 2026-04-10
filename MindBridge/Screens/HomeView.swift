import SwiftUI

// MARK: - PANTALLA 1: SPLASH / HOME

struct HomeView: View {
    @State private var logoScale: CGFloat = 0.7
    @State private var logoOpacity: Double = 0
    @State private var textOffset: CGFloat = 30
    @State private var btnOpacity: Double = 0

    var body: some View {
        ZStack {
            AuthBackground()

            VStack(spacing: 0) {
                Spacer()

                // Logo + Nombre
                VStack(spacing: 16) {
                    BrainLogoView()
                        .scaleEffect(logoScale)
                        .opacity(logoOpacity)

                    VStack(spacing: 8) {
                        Text("MindBridge")
                            .font(.system(size: 44, weight: .black, design: .rounded))
                            .foregroundColor(Color.mbDark)

                        Text("TU COMPAÑERO EMOCIONAL")
                            .font(.system(size: 12, weight: .semibold))
                            .kerning(2)
                            .foregroundColor(Color.mbDark.opacity(0.5))
                    }
                    .offset(y: textOffset)
                    .opacity(logoOpacity)
                }

                Spacer()

                // Botón de inicio
                NavigationLink(destination: LoginView()) {
                    HStack {
                        Spacer()
                        Text("¡Comencemos!")
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                        Spacer()
                        Image(systemName: "arrow.right.circle.fill")
                            .font(.title2)
                    }
                    .padding(.horizontal, 24)
                    .frame(height: 58)
                    .background(Color.mbDark)
                    .foregroundColor(.white)
                    .cornerRadius(29)
                    .shadow(color: .black.opacity(0.18), radius: 12, x: 0, y: 6)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 52)
                .opacity(btnOpacity)
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            withAnimation(.spring(response: 0.7, dampingFraction: 0.65)) {
                logoScale = 1.0
                logoOpacity = 1.0
                textOffset = 0
            }
            withAnimation(.easeIn(duration: 0.5).delay(0.5)) {
                btnOpacity = 1.0
            }
        }
    }
}

// MARK: - Ícono del cerebro (SVG-like con SwiftUI)

struct BrainLogoView: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.mbDark)
                .frame(width: 140, height: 140)

            Image(systemName: "brain.head.profile")
                .resizable()
                .scaledToFit()
                .frame(width: 70, height: 70)
                .foregroundColor(Color.mbPink)
        }
        .shadow(color: Color.mbDark.opacity(0.3), radius: 16, x: 0, y: 8)
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
    .environmentObject(AppState())
}
