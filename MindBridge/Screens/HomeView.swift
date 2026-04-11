import SwiftUI

// MARK: - PANTALLA 1: HOME CON PERSONAJE

struct HomeView: View {
    @State private var logoOpacity:  Double  = 0
    @State private var textOpacity:  Double  = 0
    @State private var btnOpacity:   Double  = 0
    @State private var tag1:         Bool    = false
    @State private var tag2:         Bool    = false
    @State private var tag3:         Bool    = false
    @State private var charOffset:   CGFloat = 400
    @State private var charBounce:   CGFloat = 0
    @State private var eyeBlink:     Bool    = false
    @State private var charScale:    CGFloat = 1.0
    @State private var squish:       CGFloat = 1.0

    var body: some View {
        GeometryReader { geo in
            ZStack {

                // ── FONDO CREMA ───────────────────────────────────
                Color(hex: "FDF6F0").ignoresSafeArea()

                // Círculo decorativo top-right
                Circle()
                    .fill(Color.mbPink.opacity(0.18))
                    .frame(width: 180, height: 180)
                    .offset(x: geo.size.width * 0.38, y: -geo.size.height * 0.04)

                // Círculo decorativo left
                Circle()
                    .fill(Color.mbOrange.opacity(0.08))
                    .frame(width: 120, height: 120)
                    .offset(x: -geo.size.width * 0.38, y: geo.size.height * 0.12)

                VStack(spacing: 0) {

                    // ── TÍTULO EDITORIAL ──────────────────────────
                    VStack(alignment: .leading, spacing: 2) {
                        Text("¿Listo para")
                            .font(.system(
                                size: geo.size.width * 0.125,
                                weight: .black,
                                design: .rounded
                            ))
                            .foregroundColor(Color.mbDark)

                        Text("sentirte")
                            .font(.system(
                                size: geo.size.width * 0.125,
                                weight: .black,
                                design: .rounded
                            ))
                            .foregroundColor(Color.mbDark)

                        Text("mejor?")
                            .font(.system(
                                size: geo.size.width * 0.130,
                                weight: .black,
                                design: .serif
                            ))
                            .foregroundColor(Color.mbOrange)
                            .italic()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 26)
                    .padding(.top, geo.size.height * 0.065)
                    .opacity(textOpacity)
                    .offset(y: textOpacity == 0 ? -16 : 0)

                    // ── TARJETA CENTRAL ───────────────────────────
                    ZStack {
                        // Fondo oscuro de tarjeta
                        RoundedRectangle(cornerRadius: 34)
                            .fill(Color.mbDark)
                            .frame(
                                width:  geo.size.width * 0.88,
                                height: geo.size.height * 0.40
                            )

                        // Sombra interna decorativa
                        Circle()
                            .fill(Color.mbOrange.opacity(0.12))
                            .frame(width: 130, height: 130)
                            .offset(x: -90, y: -50)

                        Circle()
                            .fill(Color.mbPink.opacity(0.10))
                            .frame(width: 100, height: 100)
                            .offset(x: 110, y: 50)

                        // ── PERSONAJE ─────────────────────────────
                        ZStack {
                            // Sombra del personaje en el suelo
                            Ellipse()
                                .fill(Color.black.opacity(0.18))
                                .frame(width: 100, height: 14)
                                .offset(y: geo.size.height * 0.155)
                                .scaleEffect(x: squish, y: 1.0)

                            // Cuerpo del personaje
                            CharacterView(
                                geo: geo,
                                eyeBlink: eyeBlink
                            )
                            .scaleEffect(x: squish, y: 2.0 - squish)
                        }
                        .offset(y: charBounce)
                        .offset(y: charOffset)

                        // ── TAGS FLOTANTES ────────────────────────
                        // Tag "calma" — rosa, izquierda
                        FloatingTag(
                            text: "calma",
                            bg: Color.mbPink,
                            fg: Color.mbDark,
                            rotation: -7
                        )
                        .offset(
                            x: -geo.size.width * 0.26,
                            y: -geo.size.height * 0.09
                        )
                        .scaleEffect(tag1 ? 1.0 : 0.1)
                        .opacity(tag1 ? 1.0 : 0)
                        .animation(
                            .spring(response: 0.5, dampingFraction: 0.55)
                                .delay(1.2),
                            value: tag1
                        )

                        // Tag "bienestar" — crema, centro-derecha
                        FloatingTag(
                            text: "bienestar",
                            bg: Color(hex: "FDF6F0"),
                            fg: Color.mbOrange,
                            rotation: 5
                        )
                        .offset(
                            x: geo.size.width * 0.14,
                            y: -geo.size.height * 0.13
                        )
                        .scaleEffect(tag2 ? 1.0 : 0.1)
                        .opacity(tag2 ? 1.0 : 0)
                        .animation(
                            .spring(response: 0.5, dampingFraction: 0.55)
                                .delay(1.45),
                            value: tag2
                        )

                        // Tag "hola!" — naranja, derecha
                        FloatingTag(
                            text: "hola! 👋",
                            bg: Color.mbOrange,
                            fg: Color.white,
                            rotation: -5
                        )
                        .offset(
                            x: geo.size.width * 0.26,
                            y: geo.size.height * 0.06
                        )
                        .scaleEffect(tag3 ? 1.0 : 0.1)
                        .opacity(tag3 ? 1.0 : 0)
                        .animation(
                            .spring(response: 0.5, dampingFraction: 0.55)
                                .delay(1.7),
                            value: tag3
                        )
                    }
                    .opacity(logoOpacity)
                    .padding(.top, geo.size.height * 0.028)

                    // ── TAGLINE ───────────────────────────────────
                    HStack(spacing: 8) {
                        Circle()
                            .fill(Color.mbOrange)
                            .frame(width: 6, height: 6)
                        Text("TU COMPAÑERO EMOCIONAL")
                            .font(.system(size: 11, weight: .bold))
                            .kerning(1.5)
                            .foregroundColor(Color.mbDark.opacity(0.42))
                    }
                    .padding(.top, geo.size.height * 0.022)
                    .opacity(btnOpacity)

                    Spacer()

                    // ── BOTÓN ─────────────────────────────────────
                    NavigationLink(destination: LoginView()) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 30)
                                .fill(Color.mbDark)

                            RoundedRectangle(cornerRadius: 30)
                                .fill(
                                    LinearGradient(
                                        colors: [Color.white.opacity(0.07), Color.clear],
                                        startPoint: .top,
                                        endPoint: .center
                                    )
                                )

                            RoundedRectangle(cornerRadius: 30)
                                .stroke(
                                    LinearGradient(
                                        colors: [
                                            Color.mbPink.opacity(0.45),
                                            Color.mbOrange.opacity(0.35)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    ),
                                    lineWidth: 1
                                )

                            HStack {
                                Spacer()
                                Text("¡Comencemos!")
                                    .font(.system(
                                        size: geo.size.width * 0.050,
                                        weight: .black,
                                        design: .rounded
                                    ))
                                    .foregroundColor(.white)
                                Spacer()
                                ZStack {
                                    Circle()
                                        .fill(Color.mbOrange)
                                        .frame(width: 44, height: 44)
                                    Image(systemName: "arrow.right")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundColor(.white)
                                }
                                .padding(.trailing, 8)
                            }
                            .padding(.leading, geo.size.width * 0.08)
                        }
                        .frame(
                            width:  geo.size.width * 0.84,
                            height: geo.size.height * 0.074
                        )
                    }
                    .opacity(btnOpacity)
                    .scaleEffect(btnOpacity == 0 ? 0.93 : 1.0)

                    Spacer().frame(height: geo.size.height * 0.060)
                }
            }
        }
        .navigationBarHidden(true)
        .onAppear { startAnimations() }
    }

    // MARK: - Secuencia de animaciones

    func startAnimations() {

        // 1. Título aparece
        withAnimation(.easeOut(duration: 0.55)) {
            textOpacity = 1.0
        }

        // 2. Tarjeta aparece
        withAnimation(.easeOut(duration: 0.45).delay(0.2)) {
            logoOpacity = 1.0
        }

        // 3. Personaje salta desde abajo — primer salto
        withAnimation(
            .interpolatingSpring(stiffness: 120, damping: 10)
                .delay(0.4)
        ) {
            charOffset = -10
        }

        // 3b. Squish al aterrizar
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.75) {
            withAnimation(.easeOut(duration: 0.12)) {
                squish = 1.25
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.14) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.4)) {
                    squish = 1.0
                }
            }
        }

        // 4. Segundo salto pequeño — rebote
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
            withAnimation(.interpolatingSpring(stiffness: 200, damping: 12)) {
                charBounce = -30
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.22) {
                withAnimation(.interpolatingSpring(stiffness: 180, damping: 14)) {
                    charBounce = 0
                    squish = 1.15
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                    withAnimation(.spring(response: 0.25, dampingFraction: 0.5)) {
                        squish = 1.0
                    }
                }
            }
        }

        // 5. Tercer salto más pequeño
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.25) {
            withAnimation(.interpolatingSpring(stiffness: 240, damping: 14)) {
                charBounce = -14
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
                withAnimation(.interpolatingSpring(stiffness: 200, damping: 16)) {
                    charBounce = 0
                }
            }
        }

        // 6. Tags aparecen
        tag1 = true
        tag2 = true
        tag3 = true

        // 7. Botón y tagline
        withAnimation(.easeOut(duration: 0.5).delay(1.8)) {
            btnOpacity = 1.0
        }

        // 8. Flotación continua suave
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
            withAnimation(
                .easeInOut(duration: 2.4)
                    .repeatForever(autoreverses: true)
            ) {
                charBounce = -8
            }
        }

        // 9. Parpadeo de ojos
        Timer.scheduledTimer(withTimeInterval: 3.5, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 0.10)) { eyeBlink = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.13) {
                withAnimation(.easeInOut(duration: 0.10)) { eyeBlink = false }
            }
        }
    }
}

// MARK: - Personaje naranja SVG-like

struct CharacterView: View {
    let geo: GeometryProxy
    let eyeBlink: Bool

    var size: CGFloat { geo.size.width * 0.38 }

    var body: some View {
        ZStack {

            // ── CUERPO PRINCIPAL ──────────────────────────────────
            // Forma base naranja (blob redondeado)
            ZStack {
                // Cuerpo grande
                Ellipse()
                    .fill(
                        LinearGradient(
                            colors: [Color.mbOrange, Color(hex: "D4700A")],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: size * 1.0, height: size * 0.85)
                    .offset(y: size * 0.05)

                // Pico/cabello arriba — triángulo redondeado
                RoundedTriangle()
                    .fill(
                        LinearGradient(
                            colors: [Color.mbOrange, Color(hex: "D4700A")],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: size * 0.40, height: size * 0.50)
                    .offset(y: -size * 0.38)

                // Mejillas — círculos blancos grandes (área de ojos)
                // Mejilla izquierda
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.38, height: size * 0.38)
                    .offset(x: -size * 0.20, y: -size * 0.08)

                // Mejilla derecha
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.38, height: size * 0.38)
                    .offset(x: size * 0.20, y: -size * 0.08)

                // ── OJOS ──────────────────────────────────────────
                // Ojo izquierdo
                ZStack {
                    Circle()
                        .fill(Color.mbDark)
                        .frame(
                            width:  size * 0.16,
                            height: eyeBlink ? size * 0.02 : size * 0.16
                        )
                    if !eyeBlink {
                        // Brillo del ojo
                        Circle()
                            .fill(Color.white)
                            .frame(width: size * 0.05, height: size * 0.05)
                            .offset(x: size * 0.03, y: -size * 0.03)
                    }
                }
                .animation(.easeInOut(duration: 0.08), value: eyeBlink)
                .offset(x: -size * 0.20, y: -size * 0.10)

                // Ojo derecho
                ZStack {
                    Circle()
                        .fill(Color.mbDark)
                        .frame(
                            width:  size * 0.16,
                            height: eyeBlink ? size * 0.02 : size * 0.16
                        )
                    if !eyeBlink {
                        Circle()
                            .fill(Color.white)
                            .frame(width: size * 0.05, height: size * 0.05)
                            .offset(x: size * 0.03, y: -size * 0.03)
                    }
                }
                .animation(.easeInOut(duration: 0.08), value: eyeBlink)
                .offset(x: size * 0.20, y: -size * 0.10)

                // ── SONRISA ───────────────────────────────────────
                Arc()
                    .stroke(Color.mbDark, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                    .frame(width: size * 0.28, height: size * 0.14)
                    .offset(y: size * 0.16)

                // ── PIERNAS ───────────────────────────────────────
                // Pierna izquierda
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.mbDark)
                    .frame(width: size * 0.10, height: size * 0.32)
                    .offset(x: -size * 0.18, y: size * 0.52)

                // Pierna derecha
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.mbDark)
                    .frame(width: size * 0.10, height: size * 0.32)
                    .offset(x: size * 0.18, y: size * 0.52)

                // ── ZAPATOS ───────────────────────────────────────
                // Zapato izquierdo
                Ellipse()
                    .fill(Color.mbOrange)
                    .frame(width: size * 0.22, height: size * 0.12)
                    .offset(x: -size * 0.19, y: size * 0.70)

                // Zapato derecho
                Ellipse()
                    .fill(Color.mbOrange)
                    .frame(width: size * 0.22, height: size * 0.12)
                    .offset(x: size * 0.19, y: size * 0.70)
            }
        }
        .frame(
            width:  size * 1.1,
            height: size * 1.6
        )
    }
}

// MARK: - Triángulo redondeado (pico del personaje)

struct RoundedTriangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: rect.maxY),
            control: CGPoint(x: rect.maxX, y: rect.minY + rect.height * 0.3)
        )
        path.addQuadCurve(
            to: CGPoint(x: rect.minX, y: rect.maxY),
            control: CGPoint(x: rect.midX, y: rect.maxY + rect.height * 0.1)
        )
        path.addQuadCurve(
            to: CGPoint(x: rect.midX, y: rect.minY),
            control: CGPoint(x: rect.minX, y: rect.minY + rect.height * 0.3)
        )
        path.closeSubpath()
        return path
    }
}

// MARK: - Arco para la sonrisa

struct Arc: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: rect.minY),
            control: CGPoint(x: rect.midX, y: rect.maxY)
        )
        return path
    }
}

// MARK: - Tag flotante

struct FloatingTag: View {
    let text: String
    let bg: Color
    let fg: Color
    let rotation: Double

    var body: some View {
        Text(text)
            .font(.system(size: 17, weight: .black, design: .rounded))
            .foregroundColor(fg)
            .padding(.horizontal, 18)
            .padding(.vertical, 11)
            .background(bg)
            .cornerRadius(50)
            .rotationEffect(.degrees(rotation))
            .shadow(color: Color.black.opacity(0.12), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    NavigationStack { HomeView() }
        .environmentObject(AppState())
}
