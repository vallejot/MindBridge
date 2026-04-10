import SwiftUI

// MARK: - PANTALLA 7: DASHBOARD

struct DashboardView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ZStack {
            CreamBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    Spacer().frame(height: 16)

                    // Header
                    VStack(alignment: .leading, spacing: 6) {
                        Text("VIERNES, 11 ABRIL")
                            .font(.system(size: 11, weight: .bold))
                            .kerning(0.5)
                            .foregroundColor(Color.mbDark.opacity(0.45))

                        Text("Hola, \(appState.userName.isEmpty ? "amigo" : appState.userName) 👋")
                            .font(.system(size: 26, weight: .black, design: .rounded))
                            .foregroundColor(Color.mbDark)

                        HStack(spacing: 6) {
                            Text("🔥")
                                .font(.system(size: 14))
                            Text("\(appState.streakDays) días seguidos")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal, 13)
                        .padding(.vertical, 5)
                        .background(Color.mbOrange)
                        .cornerRadius(18)
                    }
                    .padding(.horizontal, 22)

                    // Semana emocional
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Tu semana")
                            .font(.system(size: 14, weight: .black, design: .rounded))
                            .foregroundColor(Color.mbDark)

                        HStack(spacing: 0) {
                            ForEach(appState.weekMoods) { day in
                                WeekDayCell(day: day)
                                    .frame(maxWidth: .infinity)
                            }
                        }
                    }
                    .padding(.horizontal, 22)
                    .padding(.top, 22)

                    // Tarjeta de acción principal (naranja)
                    NavigationLink(destination: MoodCheckInView()) {
                        HStack(spacing: 16) {
                            Text("🧾")
                                .font(.system(size: 34))
                            VStack(alignment: .leading, spacing: 3) {
                                Text("Registro de hoy")
                                    .font(.system(size: 15, weight: .black, design: .rounded))
                                    .foregroundColor(.white)
                                Text("¿Cómo te sientes ahora?")
                                    .font(.system(size: 12))
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.white.opacity(0.7))
                        }
                        .padding(18)
                        .background(Color.mbOrange)
                        .cornerRadius(20)
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 18)

                    // Grid de acciones secundarias
                    HStack(spacing: 12) {
                        NavigationLink(destination: BreathingView()) {
                            ActionCard(icon: "🧘", title: "Respirar", subtitle: "3 min")
                        }
                        NavigationLink(destination: ScheduleView()) {
                            ActionCard(icon: "📅", title: "Mi Día", subtitle: "5 tareas")
                        }
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 12)

                    Spacer().frame(height: 30)
                }
            }
        }
    }
}

// MARK: - Celda del día de la semana

struct WeekDayCell: View {
    let day: WeekDay

    var body: some View {
        VStack(spacing: 6) {
            Text(day.letter)
                .font(.system(size: 9, weight: .bold))
                .foregroundColor(Color.mbDark.opacity(0.4))
            Text(day.mood)
                .font(.system(size: 18))
            ZStack {
                Circle()
                    .fill(day.isToday ? Color.mbDark : Color.white)
                    .frame(width: 28, height: 28)
                Text("\(day.day)")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(day.isToday ? .white : Color.mbDark.opacity(0.5))
            }
        }
    }
}

// MARK: - Tarjeta de acción pequeña

struct ActionCard: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(icon)
                .font(.system(size: 28))
            Text(title)
                .font(.system(size: 14, weight: .black, design: .rounded))
                .foregroundColor(Color.mbDark)
            Text(subtitle)
                .font(.system(size: 12))
                .foregroundColor(Color.mbDark.opacity(0.45))
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(18)
        .overlay(RoundedRectangle(cornerRadius: 18)
            .stroke(Color.black.opacity(0.05), lineWidth: 0.5))
    }
}

#Preview {
    NavigationStack {
        DashboardView()
    }
    .environmentObject(AppState())
}
