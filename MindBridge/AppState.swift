import SwiftUI
import Combine

// MARK: - APP STATE (Observable object compartido)

class AppState: ObservableObject {
    @Published var userName: String = ""
    @Published var isLoggedIn: Bool = false
    @Published var selectedMood: MoodOption? = nil
    @Published var journalText: String = ""
    @Published var streakDays: Int = 7
    @Published var weekMoods: [WeekDay] = WeekDay.sampleWeek()
    @Published var moodHistory: [MoodEntry] = []
}
struct MoodEntry: Codable, Identifiable {
    let id: UUID
    let date: Date
    let mood: String
    let emoji: String
    let journal: String
    let aiResponse: String
}

// MARK: - MODELOS DE DATOS

enum MoodOption: String, CaseIterable {
    case great = "Genial"
    case good = "Bien"
    case okay = "Regular"
    case bad = "Mal"
    case anxious = "Ansioso"

    var emoji: String {
        switch self {
        case .great:   return "😄"
        case .good:    return "🙂"
        case .okay:    return "😐"
        case .bad:     return "😟"
        case .anxious: return "😰"
        }
    }

    var color: Color {
        switch self {
        case .great:   return Color(hex: "4CAF7D")
        case .good:    return Color(hex: "5B8DEF")
        case .okay:    return Color(hex: "EC853B")
        case .bad:     return Color(hex: "D4789E")
        case .anxious: return Color(hex: "E8524A")
        }
    }
}

struct WeekDay: Identifiable {
    let id = UUID()
    let letter: String
    let day: Int
    let mood: String
    let isToday: Bool

    static func sampleWeek() -> [WeekDay] {
        [
            WeekDay(letter: "L", day: 7,  mood: "😄", isToday: false),
            WeekDay(letter: "M", day: 8,  mood: "🙂", isToday: false),
            WeekDay(letter: "M", day: 9,  mood: "😟", isToday: false),
            WeekDay(letter: "J", day: 10, mood: "😐", isToday: false),
            WeekDay(letter: "V", day: 11, mood: "😊", isToday: true),
            WeekDay(letter: "S", day: 12, mood: "—",  isToday: false),
            WeekDay(letter: "D", day: 13, mood: "—",  isToday: false),
        ]
    }
}

struct ScheduleItem: Identifiable {
    let id = UUID()
    let time: String
    let title: String
    let tag: String
    let tagColor: Color
    let tagBg: Color
    let dotColor: Color
}

// MARK: - COLORES GLOBALES

extension Color {
    static let mbPink    = Color(hex: "E4ACC6")
    static let mbOrange  = Color(hex: "EC853B")
    static let mbDark    = Color(hex: "181A1F")
    static let mbCream   = Color(hex: "FDF6F0")
    static let mbSoftPink = Color(hex: "F9EFF5")
    static let mbMidPink = Color(hex: "D4789E")
    static let mbBlue    = Color(hex: "5B8DEF")
    static let mbGreen   = Color(hex: "4CAF7D")

    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB,
                  red: Double(r) / 255,
                  green: Double(g) / 255,
                  blue: Double(b) / 255,
                  opacity: Double(a) / 255)
    }
}
