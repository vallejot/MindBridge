import SwiftUI

// MARK: - PANTALLA 10: PERFIL REDISEÑADO

struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    @State private var navigateToHome = false

    var body: some View {
        ZStack {
            Color.mbCream.ignoresSafeArea()

            // Blob rosa arriba
            Circle()
                .fill(Color.mbPink.opacity(0.4))
                .frame(width: 260, height: 260)
                .offset(x: -80, y: -120)
                .ignoresSafeArea()

            // Blob naranja derecha
            Circle()
                .fill(Color.mbOrange.opacity(0.12))
                .frame(width: 200, height: 200)
                .offset(x: 140, y: -60)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {

                    // ── HEADER HERO ──────────────────────────────────
                    VStack(spacing: 0) {
                        // Banner superior oscuro
                        ZStack {
                            // Fondo oscuro con forma
                            RoundedRectangle(cornerRadius: 0)
                                .fill(Color.mbDark)
                                .frame(height: 140)
                                .ignoresSafeArea(edges: .top)

                            // Círculos decorativos
                            Circle()
                                .fill(Color.mbOrange.opacity(0.25))
                                .frame(width: 120, height: 120)
                                .offset(x: 130, y: -30)

                            Circle()
                                .fill(Color.mbPink.opacity(0.2))
                                .frame(width: 80, height: 80)
                                .offset(x: -120, y: 20)

                            // Texto bienvenida
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("MI PERFIL")
                                        .font(.system(size: 11, weight: .bold))
                                        .kerning(1.5)
                                        .foregroundColor(.white.opacity(0.5))
                                    Text(appState.userName.isEmpty ? "Usuario" : appState.userName)
                                        .font(.system(size: 26, weight: .black, design: .rounded))
                                        .foregroundColor(.white)
                                }
                                Spacer()
                            }
                            .padding(.horizontal, 24)
                            .padding(.top, 16)
                        }

                        // Avatar centrado sobre el banner
                        ZStack {
                            // Sombra/halo
                            Circle()
                                .fill(Color.mbPink.opacity(0.3))
                                .frame(width: 100, height: 100)
                                .blur(radius: 8)

                            // Avatar principal
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.mbPink, Color.mbOrange],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 90, height: 90)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.white, lineWidth: 4)
                                    )
                                Text("🌸")
                                    .font(.system(size: 42))
                            }

                            // Badge de racha
                            VStack {
                                Spacer()
                                HStack {
                                    Spacer()
                                    ZStack {
                                        Circle()
                                            .fill(Color.mbOrange)
                                            .frame(width: 28, height: 28)
                                            .overlay(Circle().stroke(Color.white, lineWidth: 2))
                                        Text("")
                                            .font(.system(size: 13))
                                    }
                                }
                            }
                            .frame(width: 90, height: 90)
                        }
                        .offset(y: -45)
                        .padding(.bottom, -30)

                        // Nombre y email
                        VStack(spacing: 4) {
                            Text(appState.userName.isEmpty ? "Usuario" : appState.userName)
                                .font(.system(size: 22, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbDark)

                            Text("sofia@email.com")
                                .font(.system(size: 13))
                                .foregroundColor(Color.mbOrange)
                        }
                        .padding(.top, 8)
                    }

                    // ── ESTADÍSTICAS ─────────────────────────────────
                    HStack(spacing: 0) {
                        StatBubble(
                            value: "\(appState.streakDays)",
                            label: "Racha días",
                            icon: "🔥",
                            color: Color.mbOrange
                        )
                        Rectangle()
                            .fill(Color.mbDark.opacity(0.07))
                            .frame(width: 1, height: 50)
                        StatBubble(
                            value: "\(appState.moodHistory.count > 0 ? appState.moodHistory.count : 23)",
                            label: "Registros",
                            icon: "📝",
                            color: Color.mbMidPink
                        )
                        Rectangle()
                            .fill(Color.mbDark.opacity(0.07))
                            .frame(width: 1, height: 50)
                        StatBubble(
                            value: "12",
                            label: "Meditaciones",
                            icon: "🧘",
                            color: Color.mbBlue
                        )
                    }
                    .padding(.vertical, 18)
                    .background(Color.white)
                    .cornerRadius(24)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(Color.mbPink.opacity(0.25), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                    // ── ESTADO EMOCIONAL HOY ─────────────────────────
                    HStack(spacing: 14) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color.mbSoftPink)
                                .frame(width: 46, height: 46)
                            Text(appState.selectedMood?.emoji ?? "😊")
                                .font(.system(size: 24))
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Estado de hoy")
                                .font(.system(size: 13, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbDark)
                            Text(appState.selectedMood == nil
                                 ? "Aún no has registrado hoy"
                                 : "Te sientes \(appState.selectedMood!.rawValue.lowercased())")
                                .font(.system(size: 12))
                                .foregroundColor(Color.mbDark.opacity(0.5))
                        }
                        Spacer()
                        ZStack {
                            Capsule()
                                .fill(Color.mbOrange)
                                .frame(width: 70, height: 30)
                            Text("Registrar")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                    .padding(16)
                    .background(Color.white)
                    .cornerRadius(20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.mbPink.opacity(0.3), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                    .padding(.top, 14)

                    // ── CONFIGURACIÓN ────────────────────────────────
                    VStack(alignment: .leading, spacing: 10) {
                        Text("CONFIGURACIÓN")
                            .font(.system(size: 11, weight: .bold))
                            .kerning(1.2)
                            .foregroundColor(Color.mbDark.opacity(0.35))
                            .padding(.leading, 4)

                        VStack(spacing: 0) {
                            ProfileRowNew(
                                icon: "🔔",
                                iconBg: Color(hex: "FBEAF0"),
                                iconAccent: Color.mbMidPink,
                                title: "Notificaciones",
                                subtitle: "Recordatorios diarios"
                            )
                            Divider()
                                .padding(.leading, 70)
                                .overlay(Color.mbPink.opacity(0.3))

                            ProfileRowNew(
                                icon: "♿",
                                iconBg: Color(hex: "E8EEFF"),
                                iconAccent: Color.mbBlue,
                                title: "Accesibilidad",
                                subtitle: "Voz, tamaño de texto"
                            )
                            Divider()
                                .padding(.leading, 70)
                                .overlay(Color.mbPink.opacity(0.3))

                            ProfileRowNew(
                                icon: "🔒",
                                iconBg: Color(hex: "E8F5EE"),
                                iconAccent: Color.mbGreen,
                                title: "Privacidad",
                                subtitle: "Tus datos, cifrado"
                            )
                            Divider()
                                .padding(.leading, 70)
                                .overlay(Color.mbPink.opacity(0.3))

                            ProfileRowNew(
                                icon: "📊",
                                iconBg: Color(hex: "FFE8D6"),
                                iconAccent: Color.mbOrange,
                                title: "Mi progreso",
                                subtitle: "Historial emocional"
                            )
                        }
                        .background(Color.white)
                        .cornerRadius(22)
                        .overlay(
                            RoundedRectangle(cornerRadius: 22)
                                .stroke(Color.mbPink.opacity(0.2), lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 22)

                    // ── CERRAR SESIÓN ────────────────────────────────
                    Button(action: logout) {
                        HStack(spacing: 14) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(hex: "FEE8E7"))
                                    .frame(width: 42, height: 42)
                                Text("🚪")
                                    .font(.system(size: 20))
                            }
                            Text("Cerrar sesión")
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(Color(hex: "E8524A"))
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 12))
                                .foregroundColor(Color(hex: "E8524A").opacity(0.4))
                        }
                        .padding(16)
                        .background(Color.white)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color(hex: "E8524A").opacity(0.2), lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                    .padding(.bottom, 36)
                }
            }
        }
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $navigateToHome) {
            HomeView()
        }
    }

    func logout() {
        appState.isLoggedIn = false
        appState.userName = ""
        navigateToHome = true
    }
}

// MARK: - Burbuja de estadística

struct StatBubble: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(icon)
                .font(.system(size: 16))
            Text(value)
                .font(.system(size: 22, weight: .black, design: .rounded))
                .foregroundColor(Color.mbDark)
            Text(label)
                .font(.system(size: 10, weight: .semibold))
                .foregroundColor(Color.mbDark.opacity(0.4))
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Fila de perfil rediseñada

struct ProfileRowNew: View {
    let icon: String
    let iconBg: Color
    let iconAccent: Color
    let title: String
    let subtitle: String

    var body: some View {
        Button(action: {}) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(iconBg)
                        .frame(width: 42, height: 42)
                    Text(icon)
                        .font(.system(size: 20))
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color.mbDark)
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(Color.mbDark.opacity(0.4))
                }

                Spacer()

                ZStack {
                    Circle()
                        .fill(iconAccent.opacity(0.1))
                        .frame(width: 26, height: 26)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(iconAccent.opacity(0.6))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 13)
        }
    }
}

#Preview {
    NavigationStack {
        ProfileView()
    }
    .environmentObject(AppState())
}
