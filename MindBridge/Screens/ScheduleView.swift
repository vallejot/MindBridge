import SwiftUI

// MARK: - PANTALLA 9: MI DÍA (AGENDA ADAPTATIVA)

struct ScheduleView: View {
    @EnvironmentObject var appState: AppState

    private let items: [ScheduleItem] = [
        ScheduleItem(time: "8:00",  title: "Clase de Cálculo",
                     tag: "Estudio",   tagColor: Color(hex: "5B8DEF"), tagBg: Color(hex: "E8EEFF"),
                     dotColor: Color(hex: "5B8DEF")),
        ScheduleItem(time: "10:30", title: "Pausa activa 🌿 10 min",
                     tag: "Descanso",  tagColor: Color(hex: "4CAF7D"), tagBg: Color(hex: "E8F5EE"),
                     dotColor: Color(hex: "4CAF7D")),
        ScheduleItem(time: "12:00", title: "Respiración guiada",
                     tag: "Bienestar", tagColor: Color(hex: "EC853B"), tagBg: Color(hex: "FFE8D6"),
                     dotColor: Color(hex: "EC853B")),
        ScheduleItem(time: "15:00", title: "Tarea de Historia",
                     tag: "Estudio",   tagColor: Color(hex: "5B8DEF"), tagBg: Color(hex: "E8EEFF"),
                     dotColor: Color(hex: "D4789E")),
        ScheduleItem(time: "18:00", title: "Tiempo con amigos",
                     tag: "Social",    tagColor: Color(hex: "D4789E"), tagBg: Color(hex: "FBEAF0"),
                     dotColor: Color(hex: "E4ACC6")),
    ]

    var body: some View {
        ZStack {
            CreamBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    Spacer().frame(height: 16)

                    // Header
                    HStack {
                        Text("Mi Día")
                            .font(.system(size: 22, weight: .black, design: .rounded))
                            .foregroundColor(Color.mbDark)
                        Spacer()
                        Button(action: {}) {
                            Image(systemName: "plus")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 38, height: 38)
                                .background(Color.mbDark)
                                .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal, 22)

                    // Banner de estado adaptado
                    HStack(spacing: 12) {
                        Text(appState.selectedMood?.emoji ?? "😐")
                            .font(.system(size: 28))
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Adaptado a tu estado")
                                .font(.system(size: 15, weight: .black, design: .rounded))
                                .foregroundColor(.white)
                            Text("IA redujo 2 tareas por estrés detectado")
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.85))
                        }
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.mbOrange)
                    .cornerRadius(18)
                    .padding(.horizontal, 18)
                    .padding(.top, 14)

                    // Título agenda
                    Text("Agenda de hoy")
                        .font(.system(size: 14, weight: .black, design: .rounded))
                        .foregroundColor(Color.mbDark)
                        .padding(.horizontal, 22)
                        .padding(.top, 20)

                    // Timeline
                    VStack(spacing: 0) {
                        ForEach(Array(items.enumerated()), id: \.element.id) { idx, item in
                            TimelineRow(item: item, isLast: idx == items.count - 1)
                        }
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 12)
                    .padding(.bottom, 30)
                }
            }
        }
    }
}

// MARK: - Fila de timeline

struct TimelineRow: View {
    let item: ScheduleItem
    let isLast: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            // Hora
            Text(item.time)
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(Color.mbDark.opacity(0.35))
                .frame(width: 38, alignment: .trailing)
                .padding(.top, 3)

            // Línea + punto
            VStack(spacing: 0) {
                Circle()
                    .fill(item.dotColor)
                    .frame(width: 12, height: 12)
                    .padding(.top, 3)
                if !isLast {
                    Rectangle()
                        .fill(Color.mbDark.opacity(0.08))
                        .frame(width: 2)
                        .frame(maxHeight: .infinity)
                }
            }
            .frame(width: 12)

            // Tarjeta de evento
            VStack(alignment: .leading, spacing: 5) {
                Text(item.title)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(Color.mbDark)

                Text(item.tag)
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(item.tagColor)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 3)
                    .background(item.tagBg)
                    .cornerRadius(8)
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white)
            .cornerRadius(14)
            .overlay(RoundedRectangle(cornerRadius: 14)
                .stroke(Color.black.opacity(0.05), lineWidth: 0.5))
            .padding(.bottom, isLast ? 0 : 8)
        }
    }
}

#Preview {
    NavigationStack {
        ScheduleView()
    }
    .environmentObject(AppState())
}
