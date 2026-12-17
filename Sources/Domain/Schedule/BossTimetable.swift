import Foundation

public enum BossTimetable {
    public static func slots(for region: BossRegion) -> [WeeklySpawnSlot] {
        switch region {
        case .kr: return krSlots
        case .na: return naSlots
        case .eu: return euSlots
        }
    }

    public static func slots(for region: BossRegion, weekday: BossWeekday) -> [WeeklySpawnSlot] {
        slots(for: region)
            .filter { $0.weekday == weekday }
            .sorted { $0.minutesSinceMidnight < $1.minutesSinceMidnight }
    }

    // MARK: - KR (KST, Asia/Seoul)
    // Source: Pearl Abyss KR Adventurer's Guide (Dec 2025 rebalance + Oct 2026 Rawr-Rawr daily 19:30)
    private static let krSlots: [WeeklySpawnSlot] = [
        // Monday
        WeeklySpawnSlot(weekday: .monday, hour: 2, minute: 0, bosses: [.kzarka, .bulgasal]),
        WeeklySpawnSlot(weekday: .monday, hour: 11, minute: 0, bosses: [.nouver, .uturi]),
        WeeklySpawnSlot(weekday: .monday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .monday, hour: 16, minute: 0, bosses: [.kutum, .goldenPigKing]),
        WeeklySpawnSlot(weekday: .monday, hour: 19, minute: 30, bosses: [.rawrRawr]),
        WeeklySpawnSlot(weekday: .monday, hour: 20, minute: 0, bosses: [.karanda, .sangoon]),
        WeeklySpawnSlot(weekday: .monday, hour: 23, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .monday, hour: 23, minute: 30, bosses: [.offin, .bulgasal]),

        // Tuesday
        WeeklySpawnSlot(weekday: .tuesday, hour: 2, minute: 0, bosses: [.nouver, .uturi]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 11, minute: 0, bosses: [.kutum, .goldenPigKing]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 16, minute: 0, bosses: [.nouver, .sangoon]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 19, minute: 30, bosses: [.rawrRawr]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 20, minute: 0, bosses: [.kzarka, .bulgasal]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 23, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 23, minute: 30, bosses: [.karanda, .uturi]),

        // Wednesday (11:00 skipped for weekly maintenance)
        WeeklySpawnSlot(weekday: .wednesday, hour: 2, minute: 0, bosses: [.offin, .goldenPigKing]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 16, minute: 0, bosses: [.karanda, .sangoon]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 19, minute: 0, bosses: [.quint, .muraka]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 19, minute: 30, bosses: [.rawrRawr]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 20, minute: 0, bosses: [.kutum, .bulgasal]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 23, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 23, minute: 30, bosses: [.kzarka, .uturi]),

        // Thursday
        WeeklySpawnSlot(weekday: .thursday, hour: 0, minute: 15, bosses: [.vell]),
        WeeklySpawnSlot(weekday: .thursday, hour: 2, minute: 0, bosses: [.karanda, .goldenPigKing]),
        WeeklySpawnSlot(weekday: .thursday, hour: 11, minute: 0, bosses: [.kzarka, .sangoon]),
        WeeklySpawnSlot(weekday: .thursday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .thursday, hour: 16, minute: 0, bosses: [.nouver, .bulgasal]),
        WeeklySpawnSlot(weekday: .thursday, hour: 19, minute: 30, bosses: [.rawrRawr]),
        WeeklySpawnSlot(weekday: .thursday, hour: 20, minute: 0, bosses: [.nouver, .uturi]),
        WeeklySpawnSlot(weekday: .thursday, hour: 23, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .thursday, hour: 23, minute: 30, bosses: [.kutum, .goldenPigKing]),

        // Friday
        WeeklySpawnSlot(weekday: .friday, hour: 2, minute: 0, bosses: [.kutum, .sangoon]),
        WeeklySpawnSlot(weekday: .friday, hour: 11, minute: 0, bosses: [.karanda, .bulgasal]),
        WeeklySpawnSlot(weekday: .friday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .friday, hour: 16, minute: 0, bosses: [.kzarka, .uturi]),
        WeeklySpawnSlot(weekday: .friday, hour: 19, minute: 30, bosses: [.rawrRawr]),
        WeeklySpawnSlot(weekday: .friday, hour: 20, minute: 0, bosses: [.nouver, .goldenPigKing]),
        WeeklySpawnSlot(weekday: .friday, hour: 23, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .friday, hour: 23, minute: 30, bosses: [.offin, .sangoon]),

        // Saturday (20:00~23:30 skipped for Conquest War)
        WeeklySpawnSlot(weekday: .saturday, hour: 2, minute: 0, bosses: [.kutum, .bulgasal]),
        WeeklySpawnSlot(weekday: .saturday, hour: 11, minute: 0, bosses: [.karanda, .uturi]),
        WeeklySpawnSlot(weekday: .saturday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .saturday, hour: 16, minute: 0, bosses: [.kzarka, .goldenPigKing]),
        WeeklySpawnSlot(weekday: .saturday, hour: 19, minute: 0, bosses: [.quint, .muraka]),
        WeeklySpawnSlot(weekday: .saturday, hour: 19, minute: 30, bosses: [.rawrRawr]),

        // Sunday
        WeeklySpawnSlot(weekday: .sunday, hour: 0, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .sunday, hour: 2, minute: 0, bosses: [.nouver, .sangoon]),
        WeeklySpawnSlot(weekday: .sunday, hour: 11, minute: 0, bosses: [.kutum, .bulgasal]),
        WeeklySpawnSlot(weekday: .sunday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .sunday, hour: 16, minute: 0, bosses: [.karanda, .uturi]),
        WeeklySpawnSlot(weekday: .sunday, hour: 17, minute: 0, bosses: [.vell]),
        WeeklySpawnSlot(weekday: .sunday, hour: 19, minute: 30, bosses: [.rawrRawr]),
        WeeklySpawnSlot(weekday: .sunday, hour: 20, minute: 0, bosses: [.kzarka, .sangoon]),
        WeeklySpawnSlot(weekday: .sunday, hour: 23, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .sunday, hour: 23, minute: 30, bosses: [.nouver, .goldenPigKing]),
    ]

    // MARK: - NA (PT, America/Los_Angeles)
    private static let naSlots: [WeeklySpawnSlot] = [
        // Monday
        WeeklySpawnSlot(weekday: .monday, hour: 0, minute: 0, bosses: [.goldenPigKing, .kzarka]),
        WeeklySpawnSlot(weekday: .monday, hour: 10, minute: 0, bosses: [.uturi, .nouver]),
        WeeklySpawnSlot(weekday: .monday, hour: 12, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .monday, hour: 17, minute: 0, bosses: [.sangoon, .karanda]),
        WeeklySpawnSlot(weekday: .monday, hour: 20, minute: 15, bosses: [.goldenPigKing, .kutum]),
        WeeklySpawnSlot(weekday: .monday, hour: 21, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .monday, hour: 22, minute: 15, bosses: [.bulgasal, .offin]),

        // Tuesday
        WeeklySpawnSlot(weekday: .tuesday, hour: 0, minute: 0, bosses: [.sangoon, .nouver]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 10, minute: 0, bosses: [.goldenPigKing, .kutum]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 12, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 17, minute: 0, bosses: [.bulgasal, .kzarka]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 20, minute: 15, bosses: [.sangoon, .nouver]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 21, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 22, minute: 15, bosses: [.uturi, .karanda]),

        // Wednesday
        WeeklySpawnSlot(weekday: .wednesday, hour: 0, minute: 0, bosses: [.goldenPigKing, .kutum]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 10, minute: 0, bosses: [.bulgasal, .nouver]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 12, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 17, minute: 0, bosses: [.vell]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 20, minute: 15, bosses: [.sangoon, .karanda]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 21, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 22, minute: 15, bosses: [.uturi, .kzarka]),

        // Thursday
        WeeklySpawnSlot(weekday: .thursday, hour: 0, minute: 0, bosses: [.bulgasal, .karanda]),
        WeeklySpawnSlot(weekday: .thursday, hour: 10, minute: 0, bosses: [.sangoon, .kzarka]),
        WeeklySpawnSlot(weekday: .thursday, hour: 12, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .thursday, hour: 14, minute: 0, bosses: [.quint, .muraka]),
        WeeklySpawnSlot(weekday: .thursday, hour: 17, minute: 0, bosses: [.uturi, .offin]),
        WeeklySpawnSlot(weekday: .thursday, hour: 20, minute: 15, bosses: [.bulgasal, .kutum]),
        WeeklySpawnSlot(weekday: .thursday, hour: 21, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .thursday, hour: 22, minute: 15, bosses: [.goldenPigKing, .nouver]),

        // Friday
        WeeklySpawnSlot(weekday: .friday, hour: 0, minute: 0, bosses: [.uturi, .kzarka]),
        WeeklySpawnSlot(weekday: .friday, hour: 10, minute: 0, bosses: [.bulgasal, .karanda]),
        WeeklySpawnSlot(weekday: .friday, hour: 12, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .friday, hour: 14, minute: 0, bosses: [.sangoon, .kutum]),
        WeeklySpawnSlot(weekday: .friday, hour: 17, minute: 0, bosses: [.goldenPigKing, .nouver]),
        WeeklySpawnSlot(weekday: .friday, hour: 20, minute: 15, bosses: [.uturi, .kzarka]),
        WeeklySpawnSlot(weekday: .friday, hour: 21, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .friday, hour: 22, minute: 15, bosses: [.sangoon, .karanda]),

        // Saturday
        WeeklySpawnSlot(weekday: .saturday, hour: 0, minute: 0, bosses: [.bulgasal, .nouver]),
        WeeklySpawnSlot(weekday: .saturday, hour: 10, minute: 0, bosses: [.uturi, .kzarka]),
        WeeklySpawnSlot(weekday: .saturday, hour: 12, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .saturday, hour: 17, minute: 0, bosses: [.quint, .muraka]),
        WeeklySpawnSlot(weekday: .saturday, hour: 22, minute: 15, bosses: [.goldenPigKing, .kutum]),

        // Sunday
        WeeklySpawnSlot(weekday: .sunday, hour: 0, minute: 0, bosses: [.sangoon, .offin]),
        WeeklySpawnSlot(weekday: .sunday, hour: 10, minute: 0, bosses: [.goldenPigKing, .kutum]),
        WeeklySpawnSlot(weekday: .sunday, hour: 12, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .sunday, hour: 14, minute: 0, bosses: [.vell]),
        WeeklySpawnSlot(weekday: .sunday, hour: 17, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .sunday, hour: 20, minute: 15, bosses: [.uturi, .karanda]),
        WeeklySpawnSlot(weekday: .sunday, hour: 21, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .sunday, hour: 22, minute: 15, bosses: [.bulgasal, .nouver]),
    ]

    // MARK: - EU (CET/CEST, Europe/Berlin)
    private static let euSlots: [WeeklySpawnSlot] = [
        // Monday
        WeeklySpawnSlot(weekday: .monday, hour: 0, minute: 15, bosses: [.uturi, .kutum]),
        WeeklySpawnSlot(weekday: .monday, hour: 2, minute: 0, bosses: [.sangoon, .karanda]),
        WeeklySpawnSlot(weekday: .monday, hour: 12, minute: 0, bosses: [.sangoon, .nouver]),
        WeeklySpawnSlot(weekday: .monday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .monday, hour: 16, minute: 0, bosses: [.uturi, .kutum]),
        WeeklySpawnSlot(weekday: .monday, hour: 19, minute: 0, bosses: [.goldenPigKing, .nouver]),
        WeeklySpawnSlot(weekday: .monday, hour: 22, minute: 15, bosses: [.bulgasal, .kzarka]),
        WeeklySpawnSlot(weekday: .monday, hour: 23, minute: 15, bosses: [.garmoth]),

        // Tuesday
        WeeklySpawnSlot(weekday: .tuesday, hour: 0, minute: 15, bosses: [.sangoon, .karanda]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 12, minute: 0, bosses: [.bulgasal, .kutum]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 16, minute: 0, bosses: [.goldenPigKing, .nouver]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 19, minute: 0, bosses: [.uturi, .kzarka]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 22, minute: 15, bosses: [.quint, .muraka]),
        WeeklySpawnSlot(weekday: .tuesday, hour: 23, minute: 15, bosses: [.garmoth]),

        // Wednesday
        WeeklySpawnSlot(weekday: .wednesday, hour: 0, minute: 15, bosses: [.goldenPigKing, .kzarka]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 12, minute: 0, bosses: [.sangoon, .karanda]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 16, minute: 0, bosses: [.bulgasal, .offin]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 19, minute: 0, bosses: [.vell]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 22, minute: 15, bosses: [.uturi, .nouver]),
        WeeklySpawnSlot(weekday: .wednesday, hour: 23, minute: 15, bosses: [.garmoth]),

        // Thursday
        WeeklySpawnSlot(weekday: .thursday, hour: 0, minute: 15, bosses: [.uturi, .nouver]),
        WeeklySpawnSlot(weekday: .thursday, hour: 2, minute: 0, bosses: [.goldenPigKing, .kzarka]),
        WeeklySpawnSlot(weekday: .thursday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .thursday, hour: 16, minute: 0, bosses: [.sangoon, .karanda]),
        WeeklySpawnSlot(weekday: .thursday, hour: 19, minute: 0, bosses: [.bulgasal, .kutum]),
        WeeklySpawnSlot(weekday: .thursday, hour: 22, minute: 15, bosses: [.quint, .muraka]),
        WeeklySpawnSlot(weekday: .thursday, hour: 23, minute: 15, bosses: [.garmoth]),

        // Friday
        WeeklySpawnSlot(weekday: .friday, hour: 0, minute: 15, bosses: [.goldenPigKing, .karanda]),
        WeeklySpawnSlot(weekday: .friday, hour: 2, minute: 0, bosses: [.bulgasal, .nouver]),
        WeeklySpawnSlot(weekday: .friday, hour: 12, minute: 0, bosses: [.uturi, .kutum]),
        WeeklySpawnSlot(weekday: .friday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .friday, hour: 16, minute: 0, bosses: [.bulgasal, .kzarka]),
        WeeklySpawnSlot(weekday: .friday, hour: 19, minute: 0, bosses: [.sangoon, .offin]),
        WeeklySpawnSlot(weekday: .friday, hour: 22, minute: 15, bosses: [.goldenPigKing, .kutum]),
        WeeklySpawnSlot(weekday: .friday, hour: 23, minute: 15, bosses: [.garmoth]),

        // Saturday
        WeeklySpawnSlot(weekday: .saturday, hour: 0, minute: 15, bosses: [.bulgasal, .kzarka]),
        WeeklySpawnSlot(weekday: .saturday, hour: 2, minute: 0, bosses: [.uturi, .offin]),
        WeeklySpawnSlot(weekday: .saturday, hour: 12, minute: 0, bosses: [.goldenPigKing, .nouver]),
        WeeklySpawnSlot(weekday: .saturday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .saturday, hour: 19, minute: 0, bosses: [.sangoon, .karanda]),

        // Sunday
        WeeklySpawnSlot(weekday: .sunday, hour: 0, minute: 15, bosses: [.bulgasal, .nouver]),
        WeeklySpawnSlot(weekday: .sunday, hour: 2, minute: 0, bosses: [.goldenPigKing, .kutum]),
        WeeklySpawnSlot(weekday: .sunday, hour: 12, minute: 0, bosses: [.uturi, .kzarka]),
        WeeklySpawnSlot(weekday: .sunday, hour: 14, minute: 0, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .sunday, hour: 16, minute: 0, bosses: [.vell]),
        WeeklySpawnSlot(weekday: .sunday, hour: 19, minute: 15, bosses: [.garmoth]),
        WeeklySpawnSlot(weekday: .sunday, hour: 22, minute: 15, bosses: [.sangoon, .karanda]),
        WeeklySpawnSlot(weekday: .sunday, hour: 23, minute: 15, bosses: [.garmoth]),
    ]
}
