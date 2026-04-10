import SwiftUI

// MARK: - PANTALLA 5: CHECK-IN EMOCIONAL

struct MoodCheckInView: View {
    @EnvironmentObject var appState: AppState
    @State private var navigateToAI = false

    var body: some View {
        ZStack {
            CreamBackground()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    Spacer().frame(height: 16)

                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: 3) {
                            Text("BUENOS DÍAS")
                                .font(.system(size: 11, weight: .bold))
                                .kerning(0.5)
                                .foregroundColor(Color.mbDark.opacity(0.45))
                            Text("¿Cómo estás hoy?")
                                .font(.system(size: 22, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbDark)
                        }
                        Spacer()
                        Circle()
                            .fill(Color.mbPink)
                            .frame(width: 44, height: 44)
                            .overlay(Text("😊").font(.system(size: 22)))
                    }
                    .padding(.horizontal, 22)
                    .padding(.top, 8)

                    // Tarjeta de estados de ánimo
                    WhiteCard(padding: 20) {
                        VStack(alignment: .leading, spacing: 18) {
                            Text("¿Cómo te sientes ahora mismo?")
                                .font(.system(size: 18, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbDark)

                            HStack(spacing: 0) {
                                ForEach(MoodOption.allCases, id: \.self) { mood in
                                    MoodFaceButton(mood: mood,
                                                   isSelected: appState.selectedMood == mood) {
                                        withAnimation(.spring(response: 0.3)) {
                                            appState.selectedMood = mood
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 18)

                    // Tarjeta de diario
                    WhiteCard(padding: 20) {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("¿Qué está en tu mente?")
                                .font(.system(size: 15, weight: .black, design: .rounded))
                                .foregroundColor(Color.mbDark)

                            ZStack(alignment: .topLeading) {
                                if appState.journalText.isEmpty {
                                    Text("Escribe libremente... La IA analizará tus emociones")
                                        .font(.system(size: 14))
                                        .foregroundColor(Color.mbDark.opacity(0.3))
                                        .padding(.top, 2)
                                }
                                TextEditor(text: $appState.journalText)
                                    .font(.system(size: 14))
                                    .frame(minHeight: 90)
                                    .scrollContentBackground(.hidden)
                                    .background(.clear)
                            }

                            HStack {
                                Spacer()
                                Label("Hablar", systemImage: "mic.fill")
                                    .font(.system(size: 11))
                                    .foregroundColor(Color.mbDark.opacity(0.3))
                            }
                        }
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 14)

                    Spacer().frame(height: 28)

                    // Botón analizar
                    Button(action: { navigateToAI = true }) {
                        HStack(spacing: 10) {
                            Image(systemName: "sparkles")
                            Text("Analizar con IA")
                                .font(.system(size: 17, weight: .bold, design: .rounded))
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(Color.mbDark)
                        .foregroundColor(.white)
                        .cornerRadius(27)
                    }
                    .padding(.horizontal, 36)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationDestination(isPresented: $navigateToAI) {
            AIResponseView()
        }
    }
}

// MARK: - Botón de cara de ánimo

struct MoodFaceButton: View {
    let mood: MoodOption
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(mood.emoji)
                    .font(.system(size: 28))
                Text(mood.rawValue)
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(Color.mbDark.opacity(0.55))
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 4)
            .background(isSelected ? Color.mbSoftPink : Color.clear)
            .cornerRadius(14)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(isSelected ? Color.mbMidPink : Color.clear, lineWidth: 2)
            )
        }
    }
}

#Preview {
    NavigationStack {
        MoodCheckInView()
    }
    .environmentObject(AppState())
}
