import SwiftUI

// MARK: - PANTALLA 5: CHECK-IN EMOCIONAL PREMIUM

struct MoodCheckInView: View {
    @EnvironmentObject var appState: AppState
    @State private var navigateToAI = false
    @State private var appear = false
    @State private var cardAppear = false
    @State private var btnAppear = false

    var body: some View {
        ZStack {
            Color.mbCream.ignoresSafeArea()

            // ── FONDOS DECORATIVOS ────────────────────────────────
            // Blob grande rosa top-right
            Ellipse()
                .fill(Color.mbPink.opacity(0.28))
                .frame(width: 280, height: 260)
                .rotationEffect(.degrees(-15))
                .offset(x: 110, y: -110)
                .blur(radius: 2)
                .ignoresSafeArea()

            // Blob naranja bottom-left
            Circle()
                .fill(Color.mbOrange.opacity(0.13))
                .frame(width: 200, height: 200)
                .offset(x: -90, y: 400)
                .blur(radius: 4)
                .ignoresSafeArea()

            // Blob rosa pequeño bottom-right
            Circle()
                .fill(Color.mbMidPink.opacity(0.10))
                .frame(width: 130, height: 130)
                .offset(x: 130, y: 380)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {

                    // ── HEADER HERO ───────────────────────────────────
                    ZStack(alignment: .bottomLeading) {
                        // Banner superior
                        RoundedRectangle(cornerRadius: 32)
                            .fill(Color.mbDark)
                            .frame(height: 160)
                            .padding(.horizontal, 16)

                        // Decoración interior del banner
                        // Círculo naranja derecha
                        Circle()
                            .fill(Color.mbOrange.opacity(0.3))
                            .frame(width: 110, height: 110)
                            .offset(x: 150, y: -60)

                        // Círculo rosa centro
                        Circle()
                            .fill(Color.mbPink.opacity(0.2))
                            .frame(width: 70, height: 70)
                            .offset(x: 100, y: 20)

                        // Contenido del banner
                        HStack(alignment: .bottom) {
                            VStack(alignment: .leading, spacing: 6) {
                                // Saludo
                                HStack(spacing: 6) {
                                    Circle()
                                        .fill(Color.mbOrange)
                                        .frame(width: 6, height: 6)
                                    Text(greetingText())
                                        .font(.system(size: 11, weight: .bold))
                                        .kerning(1.0)
                                        .foregroundColor(Color.mbOrange)
                                }

                                Text("¿Cómo estás hoy?")
                                    .font(.system(size: 24, weight: .black, design: .rounded))
                                    .foregroundColor(.white)

                                Text("Cuéntame cómo te sientes")
                                    .font(.system(size: 13))
                                    .foregroundColor(.white.opacity(0.5))
                            }
                            .padding(.leading, 32)
                            .padding(.bottom, 22)

                            Spacer()

                            // Avatar grande con mood
                            ZStack {
                                // Halo exterior
                                Circle()
                                    .fill(Color.mbPink.opacity(0.2))
                                    .frame(width: 72, height: 72)

                                // Gradiente avatar
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.mbPink, Color.mbOrange],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 58, height: 58)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                    )

                                Text(appState.selectedMood?.emoji ?? "💭")
                                    .font(.system(size: 28))
                                    .scaleEffect(appear ? 1.0 : 0.4)
                                    .animation(
                                        .spring(response: 0.5, dampingFraction: 0.55)
                                        .delay(0.3),
                                        value: appear
                                    )
                            }
                            .padding(.trailing, 32)
                            .padding(.bottom, 16)
                        }
                    }
                    .padding(.top, 16)
                    .opacity(appear ? 1 : 0)
                    .offset(y: appear ? 0 : -10)

                    // ── TARJETA MOOD ──────────────────────────────────
                    VStack(alignment: .leading, spacing: 0) {

                        // Header tarjeta
                        HStack(spacing: 10) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.mbSoftPink)
                                    .frame(width: 36, height: 36)
                                Text("🎭")
                                    .font(.system(size: 17))
                            }
                            VStack(alignment: .leading, spacing: 1) {
                                Text("Estado de ánimo")
                                    .font(.system(size: 15, weight: .black, design: .rounded))
                                    .foregroundColor(Color.mbDark)
                                Text("Selecciona cómo te sientes")
                                    .font(.system(size: 11))
                                    .foregroundColor(Color.mbDark.opacity(0.4))
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)

                        // Separador
                        Rectangle()
                            .fill(Color.mbPink.opacity(0.12))
                            .frame(height: 1)
                            .padding(.horizontal, 20)
                            .padding(.top, 14)

                        // Emojis — fila grande
                        HStack(spacing: 0) {
                            ForEach(MoodOption.allCases, id: \.self) { mood in
                                MoodButtonPremium(
                                    mood: mood,
                                    isSelected: appState.selectedMood == mood
                                ) {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.55)) {
                                        appState.selectedMood = mood
                                    }
                                }
                                .frame(maxWidth: .infinity)
                            }
                        }
                        .padding(.horizontal, 8)
                        .padding(.top, 16)
                        .padding(.bottom, 8)

                        // Banner de mood seleccionado
                        if let mood = appState.selectedMood {
                            HStack(spacing: 12) {
                                // Barra de color
                                RoundedRectangle(cornerRadius: 3)
                                    .fill(
                                        LinearGradient(
                                            colors: [mood.color, mood.color.opacity(0.4)],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .frame(width: 4, height: 40)

                                VStack(alignment: .leading, spacing: 3) {
                                    Text("Tu estado ahora")
                                        .font(.system(size: 10, weight: .bold))
                                        .kerning(0.5)
                                        .foregroundColor(Color.mbDark.opacity(0.35))
                                    HStack(spacing: 6) {
                                        Text(mood.emoji)
                                            .font(.system(size: 16))
                                        Text("Me siento \(mood.rawValue.lowercased())")
                                            .font(.system(size: 14, weight: .black, design: .rounded))
                                            .foregroundColor(mood.color)
                                    }
                                }
                                Spacer()

                                // Indicador de OK
                                ZStack {
                                    Circle()
                                        .fill(mood.color.opacity(0.12))
                                        .frame(width: 32, height: 32)
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundColor(mood.color)
                                }
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(mood.color.opacity(0.07))
                            )
                            .padding(.horizontal, 16)
                            .padding(.bottom, 16)
                            .transition(.asymmetric(
                                insertion: .move(edge: .top).combined(with: .opacity),
                                removal: .opacity
                            ))
                        } else {
                            // Placeholder cuando no hay mood
                            HStack(spacing: 8) {
                                Image(systemName: "hand.tap.fill")
                                    .font(.system(size: 12))
                                    .foregroundColor(Color.mbOrange.opacity(0.6))
                                Text("Toca un emoji para continuar")
                                    .font(.system(size: 12))
                                    .foregroundColor(Color.mbDark.opacity(0.35))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .padding(.bottom, 16)
                        }
                    }
                    .background(Color.white)
                    .cornerRadius(28)
                    .overlay(
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(
                                LinearGradient(
                                    colors: [Color.mbPink.opacity(0.4), Color.mbOrange.opacity(0.2)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
                    .shadow(color: Color.mbPink.opacity(0.08), radius: 12, x: 0, y: 4)
                    .padding(.horizontal, 16)
                    .padding(.top, 18)
                    .opacity(cardAppear ? 1 : 0)
                    .offset(y: cardAppear ? 0 : 20)

                    // ── TARJETA DIARIO ────────────────────────────────
                    VStack(alignment: .leading, spacing: 0) {

                        // Header tarjeta
                        HStack(spacing: 10) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color(hex: "FFE8D6"))
                                    .frame(width: 36, height: 36)
                                Text("✍️")
                                    .font(.system(size: 17))
                            }
                            VStack(alignment: .leading, spacing: 1) {
                                Text("¿Qué está en tu mente?")
                                    .font(.system(size: 15, weight: .black, design: .rounded))
                                    .foregroundColor(Color.mbDark)
                                Text("Escribe libremente, sin filtros")
                                    .font(.system(size: 11))
                                    .foregroundColor(Color.mbDark.opacity(0.4))
                            }
                            Spacer()
                            // Contador
                            Text("\(appState.journalText.count)")
                                .font(.system(size: 12, weight: .bold, design: .monospaced))
                                .foregroundColor(
                                    appState.journalText.count > 20
                                    ? Color.mbOrange
                                    : Color.mbDark.opacity(0.2)
                                )
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)

                        // Separador
                        Rectangle()
                            .fill(Color.mbOrange.opacity(0.10))
                            .frame(height: 1)
                            .padding(.horizontal, 20)
                            .padding(.top, 14)

                        // Editor de texto
                        ZStack(alignment: .topLeading) {
                            // Fondo crema interior
                            RoundedRectangle(cornerRadius: 18)
                                .fill(Color.mbCream.opacity(0.7))
                                .padding(.horizontal, 16)
                                .frame(minHeight: 120)

                            if appState.journalText.isEmpty {
                                Text("Hoy me siento así porque...")
                                    .font(.system(size: 14))
                                    .foregroundColor(Color.mbDark.opacity(0.22))
                                    .padding(.horizontal, 30)
                                    .padding(.top, 28)
                            }

                            TextEditor(text: $appState.journalText)
                                .font(.system(size: 14))
                                .foregroundColor(Color.mbDark)
                                .frame(minHeight: 120)
                                .scrollContentBackground(.hidden)
                                .background(.clear)
                                .padding(.horizontal, 20)
                                .padding(.top, 16)
                        }
                        .padding(.top, 12)

                        // Footer con acciones
                        HStack(spacing: 10) {
                            // Chips de palabras rápidas
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 8) {
                                    ForEach(["estresado", "ansioso", "triste", "feliz", "cansado"], id: \.self) { word in
                                        Button(action: {
                                            if appState.journalText.isEmpty {
                                                appState.journalText = "Me siento \(word)..."
                                            }
                                        }) {
                                            Text(word)
                                                .font(.system(size: 11, weight: .semibold))
                                                .foregroundColor(Color.mbMidPink)
                                                .padding(.horizontal, 10)
                                                .padding(.vertical, 5)
                                                .background(Color.mbSoftPink)
                                                .cornerRadius(10)
                                        }
                                    }
                                }
                            }

                            // Mic button
                            Button(action: {}) {
                                ZStack {
                                    Circle()
                                        .fill(Color.mbOrange)
                                        .frame(width: 36, height: 36)
                                    Image(systemName: "mic.fill")
                                        .font(.system(size: 14))
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 12)
                        .padding(.bottom, 18)
                    }
                    .background(Color.white)
                    .cornerRadius(28)
                    .overlay(
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(
                                LinearGradient(
                                    colors: [Color.mbOrange.opacity(0.25), Color.mbPink.opacity(0.3)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
                    .shadow(color: Color.mbOrange.opacity(0.06), radius: 12, x: 0, y: 4)
                    .padding(.horizontal, 16)
                    .padding(.top, 14)
                    .opacity(cardAppear ? 1 : 0)
                    .offset(y: cardAppear ? 0 : 28)

                    // ── TIPS HORIZONTALES ─────────────────────────────
                    VStack(alignment: .leading, spacing: 10) {
                        Text("¿Cómo te has sentido antes?")
                            .font(.system(size: 12, weight: .bold))
                            .kerning(0.3)
                            .foregroundColor(Color.mbDark.opacity(0.35))
                            .padding(.leading, 20)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                TipCardChip(emoji: "😤", text: "Estrés",    color: Color(hex: "EC853B"))
                                TipCardChip(emoji: "😰", text: "Ansiedad",  color: Color(hex: "D4789E"))
                                TipCardChip(emoji: "😴", text: "Cansancio", color: Color(hex: "5B8DEF"))
                                TipCardChip(emoji: "🌧️", text: "Tristeza",  color: Color(hex: "E4ACC6"))
                                TipCardChip(emoji: "🤯", text: "Sobrecarga",color: Color(hex: "E8524A"))
                            }
                            .padding(.horizontal, 20)
                            .padding(.vertical, 4)
                        }
                    }
                    .padding(.top, 18)
                    .opacity(btnAppear ? 1 : 0)

                    // ── BOTÓN ANALIZAR PREMIUM ────────────────────────
                    Button(action: { navigateToAI = true }) {
                        ZStack {
                            // Fondo oscuro base
                            RoundedRectangle(cornerRadius: 30)
                                .fill(Color.mbDark)

                            // Capa naranja sutil en el centro
                            RoundedRectangle(cornerRadius: 30)
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Color.mbOrange.opacity(0.0),
                                            Color.mbOrange.opacity(0.22),
                                            Color.mbOrange.opacity(0.0)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )

                            // Borde gradiente rosa-naranja
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(
                                    LinearGradient(
                                        colors: [
                                            Color.mbPink.opacity(0.7),
                                            Color.mbOrange,
                                            Color.mbPink.opacity(0.7)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    ),
                                    lineWidth: 1.2
                                )

                            // Contenido
                            HStack(spacing: 10) {
                                ZStack {
                                    Circle()
                                        .fill(Color.mbOrange.opacity(0.2))
                                        .frame(width: 34, height: 34)
                                    Image(systemName: "sparkles")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundColor(Color.mbOrange)
                                }
                                Text("Analizar con IA")
                                    .font(.system(size: 17, weight: .black, design: .rounded))
                                    .foregroundColor(.white)

                                Spacer()

                                ZStack {
                                    Circle()
                                        .fill(Color.white.opacity(0.08))
                                        .frame(width: 34, height: 34)
                                    Image(systemName: "arrow.right")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundColor(.white.opacity(0.7))
                                }
                            }
                            .padding(.horizontal, 14)
                        }
                        .frame(height: 60)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                    .opacity(btnAppear ? 1 : 0)
                    .scaleEffect(btnAppear ? 1 : 0.94)
                }
            }
        }
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $navigateToAI) {
            AIResponseView()
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.45)) { appear = true }
            withAnimation(.easeOut(duration: 0.5).delay(0.15)) { cardAppear = true }
            withAnimation(.easeOut(duration: 0.5).delay(0.3)) { btnAppear = true }
        }
    }

    func greetingText() -> String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 6..<12:  return "BUENOS DÍAS ☀️"
        case 12..<18: return "BUENAS TARDES 🌤️"
        default:      return "BUENAS NOCHES 🌙"
        }
    }
}

// MARK: - Botón de mood premium

struct MoodButtonPremium: View {
    let mood: MoodOption
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ZStack {
                    // Fondo cuando está seleccionado
                    if isSelected {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [mood.color.opacity(0.2), mood.color.opacity(0.08)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(width: 56, height: 56)

                        Circle()
                            .stroke(mood.color, lineWidth: 2)
                            .frame(width: 56, height: 56)
                    } else {
                        Circle()
                            .stroke(Color.mbDark.opacity(0.06), lineWidth: 1)
                            .frame(width: 56, height: 56)
                    }

                    Text(mood.emoji)
                        .font(.system(size: isSelected ? 30 : 26))
                        .scaleEffect(isSelected ? 1.08 : 1.0)
                        .animation(.spring(response: 0.3), value: isSelected)
                }

                Text(mood.rawValue)
                    .font(.system(size: 9, weight: .bold))
                    .kerning(0.2)
                    .foregroundColor(isSelected ? mood.color : Color.mbDark.opacity(0.35))
                    .animation(.easeInOut(duration: 0.2), value: isSelected)
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Chip de tip con color

struct TipCardChip: View {
    let emoji: String
    let text: String
    let color: Color

    var body: some View {
        HStack(spacing: 7) {
            Text(emoji)
                .font(.system(size: 15))
            Text(text)
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(color)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 9)
        .background(color.opacity(0.1))
        .cornerRadius(22)
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(color.opacity(0.25), lineWidth: 1)
        )
    }
}

#Preview {
    NavigationStack { MoodCheckInView() }
        .environmentObject(AppState())
}
