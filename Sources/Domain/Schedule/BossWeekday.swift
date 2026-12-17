import Foundation

/// Matches `Calendar.component(.weekday)` (1 = Sunday ... 7 = Saturday).
public enum BossWeekday: Int, CaseIterable, Codable, Sendable, Comparable, Identifiable {
    case sunday = 1
    case monday = 2
    case tuesday = 3
    case wednesday = 4
    case thursday = 5
    case friday = 6
    case saturday = 7

    public var id: Int { rawValue }

    public var shortKorean: String {
        switch self {
        case .sunday: return "일"
        case .monday: return "월"
        case .tuesday: return "화"
        case .wednesday: return "수"
        case .thursday: return "목"
        case .friday: return "금"
        case .saturday: return "토"
        }
    }

    public var koreanName: String {
        "\(shortKorean)요일"
    }

    public static let mondayFirstOrder: [BossWeekday] = [
        .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday
    ]

    public static func < (lhs: BossWeekday, rhs: BossWeekday) -> Bool {
        lhs.mondayIndex < rhs.mondayIndex
    }

    public var mondayIndex: Int {
        switch self {
        case .monday: return 0
        case .tuesday: return 1
        case .wednesday: return 2
        case .thursday: return 3
        case .friday: return 4
        case .saturday: return 5
        case .sunday: return 6
        }
    }
}
