import SwiftUI

// MARK: - PANTALLA 8: RESPIRACIÓN REDISEÑADA

struct BreathingView: View {
    @Environment(\.dismiss) var dismiss
    @State private var phase: BreathPhase = .inhale
    @State private var circleScale: CGFloat = 1.0
    @State private var timeRemaining: Int = 4
    @State private var sessionSeconds: Int = 0
    @State private var timer: Timer? = nil
    @State private var phaseTimer: Timer? = nil
    @State private var glowPulse: Bool = false
    @State private var ringRotation: Double = 0

    enum BreathPhase: String, CaseIterable {
        case inhale = "Inhala"
        case hold   = "Retén"
        case exhale = "Exhala"

        var seconds: Int {
            switch self {
            case .inhale: return 4
            case .hold:   return 7
            case .exhale: return 8
            }
        }

        var instruction: String {
            switch self {
            case .inhale: return "4 segundos"
            case .hold:   return "7 segundos"
            case .exhale: return "8 segundos"
            }
        }

        var next: BreathPhase {
            switch self {
            case .inhale: return .hold
            case .hold:   return .exhale
            case .exhale: return .inhale
            }
        }

        var icon: String {
            switch self {
            case .inhale: return "arrow.down.circle.fill"
            case .hold:   return "pause.circle.fill"
            case .exhale: return "arrow.up.circle.fill"
            }
        }

        var color: Color {
            switch self {
            case .inhale: return Color(hex: "E4ACC6")   // rosa
            case .hold:   return Color(hex: "EC853B")   // naranja
            case .exhale: return Color(hex: "D4789E")   // mid pink
            }
        }

        var message: String {
            switch self {
            case .inhale: return "Llena tus pulmones"
            case .hold:   return "Mantén la calma"
            case .exhale: return "Suelta la tensión"
            }
        }
    }

    var body: some View {
        ZStack {
            // ── FONDO DEGRADADO OSCURO ───────────────────────────
            Color.mbDark.ignoresSafeArea()

            // Blob rosa fondo
            Circle()
                .fill(phase.color.opacity(0.08))
                .frame(width: 350, height: 350)
                .blur(radius: 60)
                .animation(.easeInOut(duration: 1.5), value: phase)

            // Blob naranja esquina
            Circle()
                .fill(Color.mbOrange.opacity(0.06))
                .frame(width: 200, height: 200)
                .offset(x: 140, y: -200)
                .blur(radius: 40)

            VStack(spacing: 0) {

                // ── TOP BAR ──────────────────────────────────────
                HStack {
                    Button(action: { stop(); dismiss() }) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.white.opacity(0.1))
                                .frame(width: 40, height: 40)
                            Image(systemName: "xmark")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }

                    Spacer()

                    // Timer badge
                    HStack(spacing: 6) {
                        Circle()
                            .fill(Color.mbOrange)
                            .frame(width: 6, height: 6)
                        Text(timeString(sessionSeconds))
                            .font(.system(size: 14, weight: .bold, design: .monospaced))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(20)
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)

                // Título
                VStack(spacing: 4) {
                    Text("Respiración 4-7-8")
                        .font(.system(size: 20, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                    Text(phase.message)
                        .font(.system(size: 13))
                        .foregroundColor(phase.color)
                        .animation(.easeInOut(duration: 0.4), value: phase)
                }
                .padding(.top, 16)

                Spacer()

                // ── CÍRCULO PRINCIPAL ─────────────────────────────
                ZStack {
                    // Anillo exterior giratorio decorativo
                    Circle()
                        .stroke(
                            AngularGradient(
                                colors: [
                                    phase.color.opacity(0.0),
                                    phase.color.opacity(0.5),
                                    phase.color.opacity(0.0)
                                ],
                                center: .center
                            ),
                            lineWidth: 1.5
                        )
                        .frame(width: 280, height: 280)
                        .rotationEffect(.degrees(ringRotation))
                        .animation(.linear(duration: 8).repeatForever(autoreverses: false), value: ringRotation)

                    // Anillo exterior estático
                    Circle()
                        .stroke(phase.color.opacity(0.15), lineWidth: 1)
                        .frame(width: 260, height: 260)

                    // Anillo de progreso
                    Circle()
                        .trim(from: 0, to: progressFraction)
                        .stroke(
                            phase.color,
                            style: StrokeStyle(lineWidth: 3, lineCap: .round)
                        )
                        .frame(width: 240, height: 240)
                        .rotationEffect(.degrees(-90))
                        .animation(.linear(duration: 1), value: timeRemaining)

                    // Relleno interior con gradiente
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    phase.color.opacity(0.18),
                                    phase.color.opacity(0.05),
                                    Color.clear
                                ],
                                center: .center,
                                startRadius: 0,
                                endRadius: 100
                            )
                        )
                        .frame(width: 220, height: 220)
                        .scaleEffect(circleScale)
                        .animation(.easeInOut(duration: Double(phase.seconds)), value: circleScale)

                    // Borde interior
                    Circle()
                        .stroke(phase.color.opacity(0.4), lineWidth: 1.5)
                        .frame(width: 220, height: 220)
                        .scaleEffect(circleScale)
                        .animation(.easeInOut(duration: Double(phase.seconds)), value: circleScale)

                    // Contenido interior
                    VStack(spacing: 8) {
                        // Ícono de fase
                        Image(systemName: phase.icon)
                            .font(.system(size: 22))
                            .foregroundColor(phase.color)
                            .animation(.easeInOut(duration: 0.3), value: phase)

                        Text(phase.rawValue)
                            .font(.system(size: 22, weight: .black, design: .rounded))
                            .foregroundColor(.white)

                        Text(phase.instruction)
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.45))

                        // Número grande con color de fase
                        Text("\(timeRemaining)")
                            .font(.system(size: 52, weight: .black, design: .rounded))
                            .foregroundColor(phase.color)
                            .contentTransition(.numericText())
                            .animation(.spring(response: 0.3), value: timeRemaining)
                    }
                }
                .onAppear { ringRotation = 360 }

                Spacer()

                // ── INDICADORES DE FASE ───────────────────────────
                HStack(spacing: 10) {
                    ForEach(BreathPhase.allCases, id: \.self) { p in
                        HStack(spacing: 6) {
                            if p == phase {
                                Circle()
                                    .fill(Color.white)
                                    .frame(width: 5, height: 5)
                            }
                            Text(p.rawValue)
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundColor(p == phase ? .white : .white.opacity(0.3))
                        }
                        .padding(.horizontal, p == phase ? 16 : 14)
                        .padding(.vertical, 10)
                        .background(
                            p == phase
                            ? AnyView(
                                LinearGradient(
                                    colors: [p.color, Color.mbOrange],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                                .cornerRadius(20)
                              )
                            : AnyView(
                                Color.white.opacity(0.07)
                                    .cornerRadius(20)
                              )
                        )
                        .cornerRadius(20)
                        .animation(.spring(response: 0.4), value: phase)
                    }
                }
                .padding(.horizontal, 24)

                Spacer()

                // ── BOTÓN TERMINAR ────────────────────────────────
                Button(action: { stop(); dismiss() }) {
                    HStack(spacing: 10) {
                        Image(systemName: "stop.circle.fill")
                            .font(.system(size: 18))
                            .foregroundColor(Color.mbOrange)
                        Text("Terminar ejercicio")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        ZStack {
                            RoundedRectangle(cornerRadius: 28)
                                .fill(Color.white.opacity(0.08))
                            RoundedRectangle(cornerRadius: 28)
                                .stroke(
                                    LinearGradient(
                                        colors: [Color.mbPink.opacity(0.5), Color.mbOrange.opacity(0.5)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    ),
                                    lineWidth: 1
                                )
                        }
                    )
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 52)
            }
        }
        .navigationBarHidden(true)
        .onAppear { startSession() }
        .onDisappear { stop() }
    }

    // MARK: - Progreso del arco

    var progressFraction: CGFloat {
        let total = CGFloat(phase.seconds)
        let remaining = CGFloat(timeRemaining)
        return (total - remaining) / total
    }

    // MARK: - Lógica del temporizador

    func startSession() {
        timeRemaining = phase.seconds
        animatePhase()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            sessionSeconds += 1
        }
        scheduleNextPhase()
    }

    func scheduleNextPhase() {
        timeRemaining = phase.seconds
        phaseTimer?.invalidate()
        phaseTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { t in
            if timeRemaining > 1 {
                timeRemaining -= 1
            } else {
                t.invalidate()
                phase = phase.next
                animatePhase()
                scheduleNextPhase()
            }
        }
    }

    func animatePhase() {
        withAnimation(.easeInOut(duration: Double(phase.seconds))) {
            switch phase {
            case .inhale: circleScale = 1.25
            case .hold:   circleScale = 1.25
            case .exhale: circleScale = 1.0
            }
        }
    }

    func stop() {
        timer?.invalidate()
        phaseTimer?.invalidate()
    }

    func timeString(_ s: Int) -> String {
        String(format: "%d:%02d", s / 60, s % 60)
    }
}

#Preview {
    NavigationStack { BreathingView() }
}
