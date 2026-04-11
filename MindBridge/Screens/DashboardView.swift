import SwiftUI

// MARK: - PANTALLA 7: DASHBOARD REDISEÑADO

struct DashboardView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ZStack {
            // Fondo crema base
            Color.mbCream.ignoresSafeArea()

            // Blob decorativo rosa arriba a la derecha
            Circle()
                .fill(Color.mbPink.opacity(0.35))
                .frame(width: 220, height: 220)
                .offset(x: 130, y: -80)
                .ignoresSafeArea()

            // Blob naranja abajo a la izquierda
            Circle()
                .fill(Color.mbOrange.opacity(0.12))
                .frame(width: 180, height: 180)
                .offset(x: -80, y: 320)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {

                    // ── HEADER ──────────────────────────────────────
                    VStack(alignment: .leading, spacing: 6) {
                        Text(currentDateString())
                            .font(.system(size: 11, weight: .bold))
                            .kerning(1.2)
                            .foregroundColor(Color.mbDark.opacity(0.4))

                        HStack(alignment: .center) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Hola,")
                                    .font(.system(size: 32, weight: .black, design: .rounded))
                                    .foregroundColor(Color.mbDark)
                                Text("\(appState.userName.isEmpty ? "amigo" : appState.userName) ")
                                    .font(.system(size: 32, weight: .black, design: .rounded))
                                    .foregroundColor(Color.mbOrange)
                            }
                            Spacer()
                            // Avatar
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.mbPink, Color.mbOrange],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 52, height: 52)
                                Text("🌸")
                                    .font(.system(size: 26))
                            }
                        }

                        // Racha badge
                        HStack(spacing: 6) {
                            Text("🔥")
                                .font(.system(size: 13))
                            Text("\(appState.streakDays) días seguidos")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white)
                            Spacer()
                            Text("¡Sigue así!")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.white.opacity(0.8))
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(
                            LinearGradient(
                                colors: [Color.mbOrange, Color(hex: "E8524A")],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(20)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 20)

                    // ── SEMANA EMOCIONAL ─────────────────────────────
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Tu semana")
                                .font(.system(size: 16, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbDark)
                            Spacer()
                            Text("ver todo")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(Color.mbOrange)
                        }

                        // Tarjeta de semana
                        HStack(spacing: 0) {
                            ForEach(appState.weekMoods) { day in
                                WeekDayCell(day: day)
                                    .frame(maxWidth: .infinity)
                            }
                        }
                        .padding(.vertical, 14)
                        .padding(.horizontal, 8)
                        .background(Color.white)
                        .cornerRadius(22)
                        .overlay(
                            RoundedRectangle(cornerRadius: 22)
                                .stroke(Color.mbPink.opacity(0.3), lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 24)

                    // ── ESTADO DE HOY ────────────────────────────────
                    VStack(alignment: .leading, spacing: 12) {
                        Text("¿Cómo vas hoy?")
                            .font(.system(size: 16, weight: .black, design: .rounded))
                            .foregroundColor(Color.mbDark)

                        NavigationLink(destination: MoodCheckInView()) {
                            ZStack {
                                // Fondo con patrón
                                RoundedRectangle(cornerRadius: 24)
                                    .fill(Color.mbDark)
                                    .frame(height: 110)

                                // Círculo decorativo
                                Circle()
                                    .fill(Color.mbOrange.opacity(0.2))
                                    .frame(width: 100, height: 100)
                                    .offset(x: 110, y: -20)

                                Circle()
                                    .fill(Color.mbPink.opacity(0.15))
                                    .frame(width: 70, height: 70)
                                    .offset(x: 130, y: 30)

                                HStack(spacing: 16) {
                                    // Emoji grande
                                    ZStack {
                                        Circle()
                                            .fill(Color.white.opacity(0.1))
                                            .frame(width: 60, height: 60)
                                        Text(appState.selectedMood?.emoji ?? "🧾")
                                            .font(.system(size: 32))
                                    }

                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Registro de hoy")
                                            .font(.system(size: 16, weight: .black, design: .rounded))
                                            .foregroundColor(.white)
                                        Text(appState.selectedMood == nil
                                             ? "¿Cómo te sientes ahora?"
                                             : "Te sientes \(appState.selectedMood!.rawValue.lowercased())")
                                            .font(.system(size: 13))
                                            .foregroundColor(.white.opacity(0.7))
                                    }

                                    Spacer()

                                    ZStack {
                                        Circle()
                                            .fill(Color.mbOrange)
                                            .frame(width: 34, height: 34)
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 13, weight: .bold))
                                            .foregroundColor(.white)
                                    }
                                }
                                .padding(.horizontal, 20)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 22)

                    // ── ACCIONES RÁPIDAS ─────────────────────────────
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Acciones rápidas")
                            .font(.system(size: 16, weight: .black, design: .rounded))
                            .foregroundColor(Color.mbDark)

                        HStack(spacing: 12) {
                            // Respirar
                            NavigationLink(destination: BreathingView()) {
                                QuickActionCard(
                                    icon: "🧘",
                                    title: "Respirar",
                                    subtitle: "3 min",
                                    accent: Color.mbPink,
                                    bg: Color(hex: "F9EFF5")
                                )
                            }

                            // Mi Día
                            NavigationLink(destination: ScheduleView()) {
                                QuickActionCard(
                                    icon: "📅",
                                    title: "Mi Día",
                                    subtitle: "5 tareas",
                                    accent: Color.mbOrange,
                                    bg: Color(hex: "FFF3EA")
                                )
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 22)

                    // ── BANNER MOTIVACIONAL ──────────────────────────
                    HStack(spacing: 14) {
                        Text("💡")
                            .font(.system(size: 24))
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Consejo del día")
                                .font(.system(size: 12, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbMidPink)
                            Text("Respirar profundo 3 veces activa tu sistema nervioso parasimpático y reduce el estrés en segundos.")
                                .font(.system(size: 12))
                                .foregroundColor(Color.mbDark.opacity(0.65))
                                .lineSpacing(3)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    .padding(16)
                    .background(Color.white)
                    .cornerRadius(20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.mbPink.opacity(0.4), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                    .padding(.top, 16)

                    Spacer().frame(height: 32)
                }
            }
        }
    }

    func currentDateString() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "es_MX")
        formatter.dateFormat = "EEEE, d MMMM"
        return formatter.string(from: Date()).uppercased()
    }
}

// MARK: - Celda del día de la semana (rediseñada)

struct WeekDayCell: View {
    let day: WeekDay

    var body: some View {
        VStack(spacing: 5) {
            Text(day.letter)
                .font(.system(size: 9, weight: .bold))
                .foregroundColor(Color.mbDark.opacity(0.35))
                .kerning(0.3)

            if day.mood == "—" {
                ZStack {
                    Circle()
                        .stroke(Color.mbDark.opacity(0.08), lineWidth: 1)
                        .frame(width: 30, height: 30)
                    Text("—")
                        .font(.system(size: 12))
                        .foregroundColor(Color.mbDark.opacity(0.2))
                }
            } else {
                Text(day.mood)
                    .font(.system(size: 20))
            }

            ZStack {
                Circle()
                    .fill(day.isToday
                          ? LinearGradient(colors: [Color.mbOrange, Color(hex: "E8524A")],
                                           startPoint: .topLeading, endPoint: .bottomTrailing)
                          : LinearGradient(colors: [Color.clear, Color.clear],
                                           startPoint: .top, endPoint: .bottom))
                    .frame(width: 26, height: 26)
                if !day.isToday {
                    Circle()
                        .stroke(Color.mbDark.opacity(0.06), lineWidth: 1)
                        .frame(width: 26, height: 26)
                }
                Text("\(day.day)")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(day.isToday ? .white : Color.mbDark.opacity(0.45))
            }
        }
    }
}

// MARK: - Tarjeta de acción rápida (rediseñada)

struct QuickActionCard: View {
    let icon: String
    let title: String
    let subtitle: String
    let accent: Color
    let bg: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(accent.opacity(0.2))
                    .frame(width: 46, height: 46)
                Text(icon)
                    .font(.system(size: 24))
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .black, design: .rounded))
                    .foregroundColor(Color.mbDark)
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(Color.mbDark.opacity(0.45))
            }

            Spacer()

            HStack {
                Spacer()
                ZStack {
                    Circle()
                        .fill(accent.opacity(0.15))
                        .frame(width: 28, height: 28)
                    Image(systemName: "arrow.right")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(accent)
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 140)
        .background(bg)
        .cornerRadius(22)
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(accent.opacity(0.2), lineWidth: 1)
        )
    }
}

#Preview {
    NavigationStack {
        DashboardView()
    }
    .environmentObject(AppState())
}
