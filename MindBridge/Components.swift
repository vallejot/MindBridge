import SwiftUI

// MARK: - FORMA DE ONDA

struct WaveShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.height))
        path.addLine(to: CGPoint(x: 0, y: rect.height * 0.44))
        path.addCurve(
            to: CGPoint(x: rect.width, y: rect.height * 0.44),
            control1: CGPoint(x: rect.width * 0.30, y: rect.height * 0.38),
            control2: CGPoint(x: rect.width * 0.70, y: rect.height * 0.52)
        )
        path.addLine(to: CGPoint(x: rect.width, y: rect.height))
        path.closeSubpath()
        return path
    }
}

// MARK: - FONDO CON ONDA (pantallas de auth)

struct AuthBackground: View {
    var body: some View {
        ZStack {
            Color.mbPink.ignoresSafeArea()
            GeometryReader { geo in
                WaveShape()
                    .fill(Color.mbOrange)
                    .frame(height: geo.size.height * 0.52)
                    .frame(maxHeight: .infinity, alignment: .bottom)
                    .ignoresSafeArea()
            }
        }
    }
}

// MARK: - FONDO CREMA (pantallas principales)

struct CreamBackground: View {
    var body: some View {
        Color.mbCream.ignoresSafeArea()
    }
}

// MARK: - BOTÓN PRIMARIO OSCURO

struct DarkPrimaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17, weight: .bold, design: .rounded))
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(Color.mbDark)
                .foregroundColor(.white)
                .cornerRadius(27)
        }
    }
}

// MARK: - BOTÓN PRIMARIO NARANJA

struct OrangePrimaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17, weight: .bold, design: .rounded))
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(Color.mbOrange)
                .foregroundColor(.white)
                .cornerRadius(27)
        }
    }
}

// MARK: - CAMPO DE TEXTO AUTH

struct AuthTextField: View {
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false

    var body: some View {
        Group {
            if isSecure {
                SecureField(placeholder, text: $text)
            } else {
                TextField(placeholder, text: $text)
                    .textInputAutocapitalization(.never)
                    .keyboardType(placeholder.lowercased().contains("correo") ? .emailAddress : .default)
            }
        }
        .padding(14)
        .background(Color.white.opacity(0.88))
        .cornerRadius(14)
        .font(.system(size: 15))
    }
}

// MARK: - TARJETA BLANCA REDONDEADA

struct WhiteCard<Content: View>: View {
    let content: Content
    var padding: CGFloat = 20

    init(padding: CGFloat = 20, @ViewBuilder content: () -> Content) {
        self.content = content()
        self.padding = padding
    }

    var body: some View {
        content
            .padding(padding)
            .background(Color.white)
            .cornerRadius(22)
    }
}

// MARK: - BARRA DE TABS

struct MainTabBar: View {
    let selected: Int
    let onSelect: (Int) -> Void

    private let tabs: [(icon: String, label: String)] = [
        ("house.fill", "Inicio"),
        ("bubble.left.fill", "Sentir"),
        ("calendar", "Mi Día"),
        ("person.fill", "Perfil"),
    ]

    var body: some View {
        HStack {
            ForEach(0..<tabs.count, id: \.self) { i in
                Button(action: { onSelect(i) }) {
                    VStack(spacing: 4) {
                        Image(systemName: tabs[i].icon)
                            .font(.system(size: 22))
                        Text(tabs[i].label)
                            .font(.system(size: 10, weight: .bold))
                    }
                    .foregroundColor(selected == i ? Color.mbOrange : Color.mbDark.opacity(0.35))
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .frame(height: 66)
        .padding(.horizontal, 8)
        .background(Color.white)
        .overlay(
            Rectangle()
                .frame(height: 0.5)
                .foregroundColor(Color.black.opacity(0.08)),
            alignment: .top
        )
    }
}
