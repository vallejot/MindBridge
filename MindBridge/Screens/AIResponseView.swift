import SwiftUI

// MARK: - PANTALLA 6: RESPUESTA DE IA

struct AIResponseView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var navigateToBreathing = false
    @State private var navigateToSchedule = false
    @State private var appear = false

    private let aiMessage = "Detecto que estás sintiendo algo de presión hoy. Es completamente normal. Lo que describes suena a estrés moderado mezclado con algo de incertidumbre.\n\nReconocer cómo te sientes ya es un gran paso. ¿Empezamos con un ejercicio de respiración de 3 minutos? 🌿"

    var body: some View {
        ZStack {
            CreamBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    Spacer().frame(height: 16)

                    // Top bar
                    HStack(spacing: 12) {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(Color.mbDark)
                                .frame(width: 38, height: 38)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.black.opacity(0.08), lineWidth: 0.5))
                        }
                        Text("Análisis emocional")
                            .font(.system(size: 18, weight: .black, design: .rounded))
                            .foregroundColor(Color.mbDark)
                    }
                    .padding(.horizontal, 20)

                    // Burbuja IA (gradiente)
                    VStack(alignment: .leading, spacing: 0) {
                        Text("✦ MindBridge IA")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 5)
                            .background(Color.mbDark)
                            .cornerRadius(16)
                            .offset(y: 14)
                            .padding(.leading, 0)

                        Text(aiMessage)
                            .font(.system(size: 14))
                            .foregroundColor(.white)
                            .lineSpacing(5)
                            .padding(20)
                            .background(
                                LinearGradient(
                                    colors: [Color.mbPink, Color.mbOrange],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .cornerRadius(20, corners: [.topRight, .bottomLeft, .bottomRight])
                            .cornerRadius(4, corners: [.topLeft])
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 24)
                    .opacity(appear ? 1 : 0)
                    .offset(y: appear ? 0 : 20)

                    // Etiquetas de emoción
                    HStack(spacing: 8) {
                        EmotionTag(icon: "😤", label: "Estrés moderado",
                                   fg: Color(hex: "EC853B"), bg: Color(hex: "FFE8D6"))
                        EmotionTag(icon: "💭", label: "Incertidumbre",
                                   fg: Color.mbBlue, bg: Color(hex: "E8EEFF"))
                        EmotionTag(icon: "✓", label: "Autoconciencia",
                                   fg: Color.mbGreen, bg: Color(hex: "E8F5EE"))
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 18)
                    .opacity(appear ? 1 : 0)

                    // Recomendaciones
                    Text("Recomendaciones para ti")
                        .font(.system(size: 15, weight: .black, design: .rounded))
                        .foregroundColor(Color.mbDark)
                        .padding(.horizontal, 20)
                        .padding(.top, 22)

                    VStack(spacing: 10) {
                        SuggestionRow(icon: "🫁",
                                      iconBg: Color(hex: "FFE8D6"),
                                      title: "Respiración 4-7-8",
                                      subtitle: "3 min · Reduce ansiedad al instante") {
                            navigateToBreathing = true
                        }
                        SuggestionRow(icon: "📅",
                                      iconBg: Color(hex: "E8F5EE"),
                                      title: "Ajustar mi día",
                                      subtitle: "IA organiza tu agenda según tu estado") {
                            navigateToSchedule = true
                        }
                        SuggestionRow(icon: "📝",
                                      iconBg: Color(hex: "E8EEFF"),
                                      title: "Diario guiado",
                                      subtitle: "Preguntas para explorar tus emociones") {}
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 10)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $navigateToBreathing) { BreathingView() }
        .navigationDestination(isPresented: $navigateToSchedule) { ScheduleView() }
        .onAppear {
            withAnimation(.easeOut(duration: 0.5).delay(0.1)) { appear = true }
        }
    }
}

// MARK: - Etiqueta de emoción

struct EmotionTag: View {
    let icon: String
    let label: String
    let fg: Color
    let bg: Color

    var body: some View {
        Text("\(icon) \(label)")
            .font(.system(size: 12, weight: .bold))
            .foregroundColor(fg)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(bg)
            .cornerRadius(18)
    }
}

// MARK: - Fila de sugerencia

struct SuggestionRow: View {
    let icon: String
    let iconBg: Color
    let title: String
    let subtitle: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Text(icon)
                    .font(.system(size: 20))
                    .frame(width: 42, height: 42)
                    .background(iconBg)
                    .cornerRadius(12)

                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color.mbDark)
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(Color.mbDark.opacity(0.45))
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 13))
                    .foregroundColor(Color.mbDark.opacity(0.25))
            }
            .padding(16)
            .background(Color.white)
            .cornerRadius(18)
            .overlay(RoundedRectangle(cornerRadius: 18)
                .stroke(Color.black.opacity(0.05), lineWidth: 0.5))
        }
    }
}

// MARK: - Extensión para cornerRadius selectivo

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect,
                                byRoundingCorners: corners,
                                cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

#Preview {
    NavigationStack {
        AIResponseView()
    }
    .environmentObject(AppState())
}
