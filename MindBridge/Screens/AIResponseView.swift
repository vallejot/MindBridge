import SwiftUI


// Agrega esto al inicio de AIResponseView.swift
struct EmotionTagData: Identifiable {
    let id = UUID()
    let icon: String
    let label: String
}

// Servicio temporal hasta conectar el backend
struct AIService {
    static func analyze(mood: String, journal: String) async throws -> AIAnalysis {
        // Simula delay de red
        try await Task.sleep(nanoseconds: 2_000_000_000)
        return AIAnalysis(
            message: "Detecto que estás sintiendo algo de presión hoy. Es completamente normal. Lo que describes suena a estrés moderado mezclado con algo de incertidumbre.\n\nReconocer cómo te sientes ya es un gran paso. ¿Empezamos con un ejercicio de respiración de 3 minutos? 🌿",
            tags: [
                EmotionTagData(icon: "", label: "Estrés moderado"),
                EmotionTagData(icon: "", label: "Incertidumbre"),
                EmotionTagData(icon: "",  label: "Autoconciencia")
            ]
        )
    }
}

struct AIAnalysis {
    let message: String
    let tags: [EmotionTagData]
}

// MARK: - PANTALLA 6: RESPUESTA IA PREMIUM

struct AIResponseView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var navigateToBreathing = false
    @State private var navigateToSchedule  = false
    @State private var appear     = false
    @State private var cardAppear = false
    @State private var recoAppear = false
    @State private var isLoading  = true
    @State private var aiMessage  = ""
    @State private var emotionTags: [EmotionTagData] = []

    var body: some View {
        ZStack {
            Color.mbCream.ignoresSafeArea()

            // Blobs de fondo
            Circle()
                .fill(Color.mbPink.opacity(0.22))
                .frame(width: 260, height: 260)
                .offset(x: 120, y: -120)
                .blur(radius: 3)
                .ignoresSafeArea()

            Circle()
                .fill(Color.mbOrange.opacity(0.10))
                .frame(width: 200, height: 200)
                .offset(x: -100, y: 420)
                .blur(radius: 4)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {

                    // ── TOP BAR ───────────────────────────────────────
                    HStack(spacing: 14) {
                        Button(action: { dismiss() }) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.white)
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.mbPink.opacity(0.3), lineWidth: 1)
                                    )
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(Color.mbDark)
                            }
                        }

                        VStack(alignment: .leading, spacing: 1) {
                            Text("ANÁLISIS IA")
                                .font(.system(size: 10, weight: .bold))
                                .kerning(1.2)
                                .foregroundColor(Color.mbOrange)
                            Text("Análisis emocional")
                                .font(.system(size: 18, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbDark)
                        }

                        Spacer()

                        // Badge del mood actual
                        if let mood = appState.selectedMood {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.mbPink, Color.mbOrange],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 42, height: 42)
                                Text(mood.emoji)
                                    .font(.system(size: 22))
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .opacity(appear ? 1 : 0)

                    // ── BURBUJA IA PREMIUM ────────────────────────────
                    VStack(alignment: .leading, spacing: 0) {

                        // Badge "MindBridge IA"
                        HStack(spacing: 6) {
                            ZStack {
                                Circle()
                                    .fill(Color.mbOrange)
                                    .frame(width: 20, height: 20)
                                Text("✦")
                                    .font(.system(size: 9, weight: .bold))
                                    .foregroundColor(.white)
                            }
                            Text("MindBridge IA")
                                .font(.system(size: 11, weight: .black))
                                .foregroundColor(.white)

                            Spacer()

                            // Indicador de procesado
                            if !isLoading {
                                HStack(spacing: 4) {
                                    Circle()
                                        .fill(Color.white.opacity(0.6))
                                        .frame(width: 5, height: 5)
                                    Text("Procesado")
                                        .font(.system(size: 10, weight: .semibold))
                                        .foregroundColor(.white.opacity(0.6))
                                }
                            }
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 12)
                        .background(Color.mbDark)
                        .cornerRadius(20, corners: [.topLeft, .topRight])

                        // Cuerpo del mensaje
                        ZStack {
                            // Fondo con gradiente diagonal
                            LinearGradient(
                                colors: [
                                    Color.mbPink,
                                    Color(hex: "E8A0BC"),
                                    Color.mbOrange
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )

                            // Círculos decorativos dentro del bubble
                            Circle()
                                .fill(Color.white.opacity(0.07))
                                .frame(width: 120, height: 120)
                                .offset(x: 110, y: -50)

                            Circle()
                                .fill(Color.white.opacity(0.05))
                                .frame(width: 80, height: 80)
                                .offset(x: -80, y: 60)

                            // Contenido
                            if isLoading {
                                VStack(spacing: 14) {
                                    HStack(spacing: 10) {
                                        ForEach(0..<3, id: \.self) { i in
                                            Circle()
                                                .fill(Color.white.opacity(0.7))
                                                .frame(width: 10, height: 10)
                                                .scaleEffect(appear ? 1.3 : 0.7)
                                                .animation(
                                                    .easeInOut(duration: 0.55)
                                                        .repeatForever(autoreverses: true)
                                                        .delay(Double(i) * 0.18),
                                                    value: appear
                                                )
                                        }
                                    }
                                    Text("Analizando tus emociones...")
                                        .font(.system(size: 13))
                                        .foregroundColor(.white.opacity(0.7))
                                }
                                .padding(.vertical, 40)
                            } else {
                                Text(aiMessage.isEmpty ? defaultMessage : aiMessage)
                                    .font(.system(size: 15))
                                    .foregroundColor(.white)
                                    .lineSpacing(6)
                                    .padding(22)
                            }
                        }
                        .cornerRadius(0)

                        // Footer del bubble con acción rápida
                        HStack(spacing: 10) {
                            Image(systemName: "heart.fill")
                                .font(.system(size: 11))
                                .foregroundColor(Color.mbPink)
                            Text("Estoy aquí para apoyarte")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(Color.mbDark.opacity(0.5))
                            Spacer()
                            Text("Respuesta IA")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(Color.mbOrange.opacity(0.7))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.mbOrange.opacity(0.08))
                                .cornerRadius(8)
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .cornerRadius(20, corners: [.bottomLeft, .bottomRight])
                    }
                    .cornerRadius(24)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(Color.mbPink.opacity(0.2), lineWidth: 1)
                    )
                    .shadow(color: Color.mbPink.opacity(0.15), radius: 16, x: 0, y: 6)
                    .padding(.horizontal, 16)
                    .padding(.top, 20)
                    .opacity(cardAppear ? 1 : 0)
                    .offset(y: cardAppear ? 0 : 20)

                    // ── ETIQUETAS EMOCIONALES ─────────────────────────
                    if !isLoading {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Emociones detectadas")
                                .font(.system(size: 12, weight: .bold))
                                .kerning(0.5)
                                .foregroundColor(Color.mbDark.opacity(0.35))
                                .padding(.leading, 4)

                            HStack(spacing: 8) {
                                if emotionTags.isEmpty {
                                    EmotionPillPremium(icon: "", label: "Estrés moderado",
                                                       fg: Color(hex: "993C1D"), bg: Color(hex: "FFE8D6"),
                                                       border: Color(hex: "EC853B").opacity(0.3))
                                    EmotionPillPremium(icon: "", label: "Incertidumbre",
                                                       fg: Color.mbBlue, bg: Color(hex: "E8EEFF"),
                                                       border: Color.mbBlue.opacity(0.25))
                                    EmotionPillPremium(icon: "", label: "Autoconciencia",
                                                       fg: Color.mbGreen, bg: Color(hex: "E8F5EE"),
                                                       border: Color.mbGreen.opacity(0.25))
                                } else {
                                    ForEach(emotionTags) { tag in
                                        EmotionPillPremium(icon: tag.icon, label: tag.label,
                                                           fg: Color.mbOrange, bg: Color(hex: "FFE8D6"),
                                                           border: Color.mbOrange.opacity(0.25))
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        .opacity(recoAppear ? 1 : 0)
                        .offset(y: recoAppear ? 0 : 12)
                    }

                    // ── RECOMENDACIONES ───────────────────────────────
                    if !isLoading {
                        VStack(alignment: .leading, spacing: 14) {

                            // Título sección
                            HStack(spacing: 8) {
                                RoundedRectangle(cornerRadius: 3)
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.mbPink, Color.mbOrange],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .frame(width: 4, height: 22)

                                Text("Recomendaciones para ti")
                                    .font(.system(size: 17, weight: .black, design: .rounded))
                                    .foregroundColor(Color.mbDark)
                            }

                            // Cards de recomendación
                            SuggestionCardPremium(
                                icon: "🫁",
                                iconBg: LinearGradient(
                                    colors: [Color(hex: "FFE8D6"), Color(hex: "FFDCC4")],
                                    startPoint: .topLeading, endPoint: .bottomTrailing),
                                accentColor: Color.mbOrange,
                                title: "Respiración 4-7-8",
                                subtitle: "3 min · Reduce ansiedad al instante",
                                tag: "Bienestar",
                                tagColor: Color.mbOrange
                            ) { navigateToBreathing = true }

                            SuggestionCardPremium(
                                icon: "📅",
                                iconBg: LinearGradient(
                                    colors: [Color(hex: "E8F5EE"), Color(hex: "D4EDE1")],
                                    startPoint: .topLeading, endPoint: .bottomTrailing),
                                accentColor: Color.mbGreen,
                                title: "Ajustar mi día",
                                subtitle: "IA organiza tu agenda según tu estado",
                                tag: "Productividad",
                                tagColor: Color.mbGreen
                            ) { navigateToSchedule = true }

                            SuggestionCardPremium(
                                icon: "📝",
                                iconBg: LinearGradient(
                                    colors: [Color(hex: "E8EEFF"), Color(hex: "D4DCFF")],
                                    startPoint: .topLeading, endPoint: .bottomTrailing),
                                accentColor: Color.mbBlue,
                                title: "Diario guiado",
                                subtitle: "Preguntas para explorar tus emociones",
                                tag: "Reflexión",
                                tagColor: Color.mbBlue
                            ) {}
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 22)
                        .opacity(recoAppear ? 1 : 0)
                        .offset(y: recoAppear ? 0 : 16)
                    }

                    // ── BANNER MOTIVACIONAL ───────────────────────────
                    if !isLoading {
                        HStack(spacing: 14) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.mbPink, Color.mbOrange],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 44, height: 44)
                                Text("")
                                    .font(.system(size: 22))
                            }

                            VStack(alignment: .leading, spacing: 3) {
                                Text("Recuerda")
                                    .font(.system(size: 12, weight: .black, design: .rounded))
                                    .foregroundColor(Color.mbMidPink)
                                Text("Reconocer cómo te sientes es el primer paso hacia el bienestar.")
                                    .font(.system(size: 12))
                                    .foregroundColor(Color.mbDark.opacity(0.6))
                                    .lineSpacing(3)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                        .padding(16)
                        .background(Color.white)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(
                                    LinearGradient(
                                        colors: [Color.mbPink.opacity(0.4), Color.mbOrange.opacity(0.3)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    ),
                                    lineWidth: 1
                                )
                        )
                        .padding(.horizontal, 16)
                        .padding(.top, 14)
                        .padding(.bottom, 36)
                        .opacity(recoAppear ? 1 : 0)
                    }
                }
            }
        }
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $navigateToBreathing) { BreathingView() }
        .navigationDestination(isPresented: $navigateToSchedule)  { ScheduleView()  }
        .onAppear {
            withAnimation(.easeOut(duration: 0.4))              { appear     = true }
            withAnimation(.easeOut(duration: 0.5).delay(0.15))  { cardAppear = true }
            withAnimation(.easeOut(duration: 0.5).delay(0.35))  { recoAppear = true }
            Task { await loadAIResponse() }
        }
    }

    // MARK: - Mensaje por defecto

    var defaultMessage: String {
        "Detecto que estás sintiendo algo de presión hoy. Es completamente normal. Lo que describes suena a estrés moderado mezclado con algo de incertidumbre.\n\nReconocer cómo te sientes ya es un gran paso. ¿Empezamos con un ejercicio de respiración de 3 minutos? "
    }

    // MARK: - Llamada a la API

    func loadAIResponse() async {
        isLoading = true
        do {
            let moodLabel = appState.selectedMood?.rawValue ?? "Regular"
            let analysis  = try await AIService.analyze(
                mood: moodLabel,
                journal: appState.journalText
            )
            await MainActor.run {
                aiMessage   = analysis.message
                emotionTags = analysis.tags
                withAnimation(.spring(response: 0.5)) { isLoading = false }
            }
        } catch {
            await MainActor.run {
                aiMessage = defaultMessage
                withAnimation(.spring(response: 0.5)) { isLoading = false }
            }
        }
    }
}

// MARK: - Pill de emoción premium

struct EmotionPillPremium: View {
    let icon: String
    let label: String
    let fg: Color
    let bg: Color
    let border: Color

    var body: some View {
        HStack(spacing: 5) {
            Text(icon)
                .font(.system(size: 13))
            Text(label)
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(fg)
        }
        .padding(.horizontal, 11)
        .padding(.vertical, 7)
        .background(bg)
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(border, lineWidth: 1)
        )
    }
}

// MARK: - Card de sugerencia premium

struct SuggestionCardPremium: View {
    let icon: String
    let iconBg: LinearGradient
    let accentColor: Color
    let title: String
    let subtitle: String
    let tag: String
    let tagColor: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                // Ícono
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(iconBg)
                        .frame(width: 52, height: 52)
                    Text(icon)
                        .font(.system(size: 24))
                }

                // Texto
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text(title)
                            .font(.system(size: 14, weight: .black, design: .rounded))
                            .foregroundColor(Color.mbDark)

                        // Tag badge
                        Text(tag)
                            .font(.system(size: 9, weight: .bold))
                            .foregroundColor(tagColor)
                            .padding(.horizontal, 7)
                            .padding(.vertical, 3)
                            .background(tagColor.opacity(0.1))
                            .cornerRadius(8)
                    }

                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(Color.mbDark.opacity(0.45))
                }

                Spacer()

                // Flecha con color de acento
                ZStack {
                    Circle()
                        .fill(accentColor.opacity(0.1))
                        .frame(width: 32, height: 32)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(accentColor)
                }
            }
            .padding(16)
            .background(Color.white)
            .cornerRadius(22)
            .overlay(
                RoundedRectangle(cornerRadius: 22)
                    .stroke(accentColor.opacity(0.15), lineWidth: 1)
            )
            .shadow(color: accentColor.opacity(0.06), radius: 8, x: 0, y: 3)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Extension cornerRadius selectivo (si no la tienes)

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    NavigationStack { AIResponseView() }
        .environmentObject(AppState())
}
