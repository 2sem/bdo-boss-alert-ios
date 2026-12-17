import Foundation

public struct BossAlarmSetting: Codable, Equatable, Sendable, Identifiable {
    public let boss: Boss
    public var isEnabled: Bool
    public var firstAlarmMinutesBefore: Int?
    public var secondAlarmMinutesBefore: Int?

    public var id: Boss { boss }

    public static let allowedMinutesRange = 1...120
    public static let quickPresets: [Int] = [3, 5, 10, 15, 20, 30, 45, 60]

    public init(
        boss: Boss,
        isEnabled: Bool = false,
        firstAlarmMinutesBefore: Int? = nil,
        secondAlarmMinutesBefore: Int? = nil
    ) {
        self.boss = boss
        self.isEnabled = isEnabled
        self.firstAlarmMinutesBefore = Self.clamped(firstAlarmMinutesBefore)
        self.secondAlarmMinutesBefore = Self.clamped(secondAlarmMinutesBefore)
    }

    public static func defaultSetting(for boss: Boss, isEnabled: Bool = false) -> BossAlarmSetting {
        BossAlarmSetting(
            boss: boss,
            isEnabled: isEnabled,
            firstAlarmMinutesBefore: boss.defaultFirstAlarmMinutes,
            secondAlarmMinutesBefore: boss.defaultSecondAlarmMinutes
        )
    }

    /// Returns deduplicated active lead times ordered from earliest (largest minutes) to latest.
    public var activeAlarms: [(order: Int, minutesBefore: Int)] {
        guard isEnabled else { return [] }
        var seen = Set<Int>()
        var result: [(order: Int, minutesBefore: Int)] = []
        if let first = Self.clamped(firstAlarmMinutesBefore) {
            seen.insert(first)
            result.append((1, first))
        }
        if let second = Self.clamped(secondAlarmMinutesBefore), !seen.contains(second) {
            result.append((2, second))
        }
        return result.sorted { $0.minutesBefore > $1.minutesBefore }
    }

    public var summaryText: String {
        guard isEnabled else { return "알림 꺼짐" }
        let items = activeAlarms.map { "\($0.minutesBefore)분 전" }
        return items.isEmpty ? "알림 시간 미설정" : items.joined(separator: " · ")
    }

    private static func clamped(_ minutes: Int?) -> Int? {
        guard let minutes else { return nil }
        guard allowedMinutesRange.contains(minutes) else {
            return min(max(minutes, allowedMinutesRange.lowerBound), allowedMinutesRange.upperBound)
        }
        return minutes
    }
}
