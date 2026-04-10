import SwiftUI

// MARK: - PANTALLA 8: EJERCICIO DE RESPIRACIÓN

struct BreathingView: View {
    @Environment(\.dismiss) var dismiss
    @State private var phase: BreathPhase = .inhale
    @State private var circleScale: CGFloat = 1.0
    @State private var timeRemaining: Int = 4
    @State private var sessionSeconds: Int = 0
    @State private var isRunning = true
    @State private var timer: Timer? = nil
    @State private var phaseTimer: Timer? = nil

    enum BreathPhase: String, CaseIterable {
        case inhale  = "Inhala"
        case hold    = "Retén"
        case exhale  = "Exhala"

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
    }

    var body: some View {
        ZStack {
            Color.mbDark.ignoresSafeArea()

            VStack {
                // Top bar
                HStack {
                    Button(action: { stop(); dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 38, height: 38)
                            .background(Color.white.opacity(0.12))
                            .cornerRadius(12)
                    }
                    Spacer()
                    Text(timeString(sessionSeconds))
                        .font(.system(size: 15, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.5))
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)

                Text("Respiración 4-7-8")
                    .font(.system(size: 20, weight: .black, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.top, 4)

                Spacer()

                // Círculo animado
                ZStack {
                    // Anillo exterior pulsante
                    Circle()
                        .stroke(Color.mbPink.opacity(0.2), lineWidth: 1)
                        .frame(width: 230, height: 230)
                        .scaleEffect(circleScale * 1.15)
                        .animation(.easeInOut(duration: 0.8).repeatForever(), value: circleScale)

                    // Círculo principal
                    Circle()
                        .fill(Color.mbPink.opacity(0.12))
                        .frame(width: 200, height: 200)
                        .overlay(
                            Circle()
                                .stroke(Color.mbPink.opacity(0.5), lineWidth: 2)
                        )
                        .scaleEffect(circleScale)

                    // Texto interior
                    VStack(spacing: 6) {
                        Text(phase.rawValue)
                            .font(.system(size: 20, weight: .black, design: .rounded))
                            .foregroundColor(.white)
                        Text(phase.instruction)
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.5))
                        Text("\(timeRemaining)")
                            .font(.system(size: 32, weight: .black, design: .rounded))
                            .foregroundColor(.white)
                    }
                }

                Spacer()

                // Indicadores de fase
                HStack(spacing: 10) {
                    ForEach(BreathPhase.allCases, id: \.self) { p in
                        Text(p.rawValue)
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(p == phase ? .white : .white.opacity(0.3))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(p == phase ? Color.mbOrange.opacity(0.75) : Color.white.opacity(0.07))
                            .cornerRadius(18)
                    }
                }

                Spacer()

                // Botón de pausa / terminar
                Button(action: { stop(); dismiss() }) {
                    Text("Terminar ejercicio")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(26)
                }
                .padding(.horizontal, 56)
                .padding(.bottom, 52)
            }
        }
        .navigationBarHidden(true)
        .onAppear { startSession() }
        .onDisappear { stop() }
    }

    // MARK: - Lógica del temporizador

    func startSession() {
        timeRemaining = phase.seconds
        animatePhase()

        // Contador de sesión
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            sessionSeconds += 1
        }

        // Fase por fase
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
            case .inhale:  circleScale = 1.25
            case .hold:    circleScale = 1.25
            case .exhale:  circleScale = 1.0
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
    NavigationStack {
        BreathingView()
    }
}
