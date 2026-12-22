import Domain
import SwiftUI

public enum BossStyle {
    public static func color(for boss: Boss) -> Color {
        switch boss {
        case .garmoth: return Color(red: 0.85, green: 0.24, blue: 0.22)
        case .vell: return Color(red: 0.14, green: 0.56, blue: 0.78)
        case .rawrRawr: return Color(red: 0.44, green: 0.62, blue: 0.26)
        case .sangoon, .goldenPigKing, .uturi, .bulgasal:
            return Color(red: 0.78, green: 0.48, blue: 0.16)
        case .quint, .muraka:
            return Color(red: 0.54, green: 0.42, blue: 0.34)
        case .kzarka: return Color(red: 0.72, green: 0.20, blue: 0.28)
        case .nouver: return Color(red: 0.84, green: 0.58, blue: 0.16)
        case .karanda: return Color(red: 0.36, green: 0.48, blue: 0.84)
        case .kutum: return Color(red: 0.58, green: 0.34, blue: 0.78)
        case .offin: return Color(red: 0.24, green: 0.64, blue: 0.52)
        }
    }

    public static func symbolName(for boss: Boss) -> String {
        switch boss {
        case .vell: return "water.waves"
        case .rawrRawr: return "scope"
        case .garmoth: return "flame.fill"
        case .sangoon, .goldenPigKing, .uturi, .bulgasal: return "sun.horizon.fill"
        case .quint, .muraka: return "mountain.2.fill"
        default: return "shield.lefthalf.filled"
        }
    }

    public static func formatCountdown(from now: Date, to target: Date) -> String {
        let totalSeconds = max(0, Int(target.timeIntervalSince(now)))
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60
        if hours >= 24 {
            let days = hours / 24
            let remHours = hours % 24
            return "\(days)일 \(remHours)시간 \(minutes)분"
        }
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }

    public static func formatLocalTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ko_KR")
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }

    public static func formatLocalDayAndTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ko_KR")
        formatter.dateFormat = "M/d (E) HH:mm"
        return formatter.string(from: date)
    }
}
