import SwiftUI

// MARK: - PANTALLA 10: PERFIL

struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    @State private var navigateToHome = false

    var body: some View {
        ZStack {
            CreamBackground()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    Spacer().frame(height: 20)

                    // Avatar + Nombre
                    VStack(spacing: 10) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.mbPink, Color.mbOrange],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 80, height: 80)
                            Text("🌸")
                                .font(.system(size: 38))
                        }

                        Text(appState.userName.isEmpty ? "Usuario" : appState.userName)
                            .font(.system(size: 22, weight: .black, design: .rounded))
                            .foregroundColor(Color.mbDark)

                        Text("sofia@email.com")
                            .font(.system(size: 13))
                            .foregroundColor(Color.mbDark.opacity(0.4))
                    }

                    // Estadísticas
                    HStack(spacing: 0) {
                        StatCell(value: "\(appState.streakDays)", label: "Racha días")
                        Divider().frame(height: 30)
                        StatCell(value: "23", label: "Registros")
                        Divider().frame(height: 30)
                        StatCell(value: "12", label: "Meditaciones")
                    }
                    .padding(.vertical, 16)
                    .background(Color.white)
                    .cornerRadius(18)
                    .overlay(RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.black.opacity(0.05), lineWidth: 0.5))
                    .padding(.horizontal, 20)
                    .padding(.top, 18)

                    // Sección configuración
                    SectionHeader(title: "CONFIGURACIÓN")
                        .padding(.horizontal, 20)
                        .padding(.top, 24)

                    VStack(spacing: 0) {
                        ProfileRow(icon: "🔔", iconBg: Color(hex: "FBEAF0"),
                                   title: "Notificaciones", subtitle: "Recordatorios diarios")
                        Divider().padding(.leading, 68)
                        ProfileRow(icon: "♿", iconBg: Color(hex: "E8EEFF"),
                                   title: "Accesibilidad", subtitle: "Voz, tamaño de texto")
                        Divider().padding(.leading, 68)
                        ProfileRow(icon: "🔒", iconBg: Color(hex: "E8F5EE"),
                                   title: "Privacidad", subtitle: "Tus datos, cifrado")
                        Divider().padding(.leading, 68)
                        ProfileRow(icon: "📊", iconBg: Color(hex: "FFE8D6"),
                                   title: "Mi progreso", subtitle: "Historial emocional")
                    }
                    .background(Color.white)
                    .cornerRadius(18)
                    .overlay(RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.black.opacity(0.05), lineWidth: 0.5))
                    .padding(.horizontal, 20)
                    .padding(.top, 10)

                    // Cerrar sesión
                    Button(action: logout) {
                        HStack(spacing: 12) {
                            Text("🚪")
                                .font(.system(size: 18))
                                .frame(width: 34, height: 34)
                                .background(Color(hex: "FEE8E7"))
                                .cornerRadius(10)
                            Text("Cerrar sesión")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(Color(hex: "E8524A"))
                            Spacer()
                        }
                        .padding(14)
                        .background(Color.white)
                        .cornerRadius(18)
                        .overlay(RoundedRectangle(cornerRadius: 18)
                            .stroke(Color.black.opacity(0.05), lineWidth: 0.5))
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                    .padding(.bottom, 30)
                }
            }
        }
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

// MARK: - Celda de estadística

struct StatCell: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 3) {
            Text(value)
                .font(.system(size: 20, weight: .black, design: .rounded))
                .foregroundColor(Color.mbDark)
            Text(label)
                .font(.system(size: 11))
                .foregroundColor(Color.mbDark.opacity(0.45))
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Encabezado de sección

struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
            .font(.system(size: 11, weight: .bold))
            .kerning(0.5)
            .foregroundColor(Color.mbDark.opacity(0.35))
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - Fila de perfil

struct ProfileRow: View {
    let icon: String
    let iconBg: Color
    let title: String
    let subtitle: String

    var body: some View {
        Button(action: {}) {
            HStack(spacing: 12) {
                Text(icon)
                    .font(.system(size: 18))
                    .frame(width: 34, height: 34)
                    .background(iconBg)
                    .cornerRadius(10)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color.mbDark)
                    Text(subtitle)
                        .font(.system(size: 11))
                        .foregroundColor(Color.mbDark.opacity(0.4))
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 12))
                    .foregroundColor(Color.mbDark.opacity(0.25))
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
        }
    }
}

#Preview {
    NavigationStack {
        ProfileView()
    }
    .environmentObject(AppState())
}
