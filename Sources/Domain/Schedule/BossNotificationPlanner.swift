import Foundation

public struct PlannedBossNotification: Equatable, Hashable, Sendable, Identifiable {
    public static let idPrefix = "bossbell."

    public let id: String
    public let boss: Boss
    public let alarmOrder: Int
    public let minutesBefore: Int
    public let spawnDate: Date
    public let fireDate: Date
    public let title: String
    public let body: String

    public init(
        id: String,
        boss: Boss,
        alarmOrder: Int,
        minutesBefore: Int,
        spawnDate: Date,
        fireDate: Date,
        title: String,
        body: String
    ) {
        self.id = id
        self.boss = boss
        self.alarmOrder = alarmOrder
        self.minutesBefore = minutesBefore
        self.spawnDate = spawnDate
        self.fireDate = fireDate
        self.title = title
        self.body = body
    }
}

public struct BossNotificationPlanner: Sendable {
    public static let defaultMaxPendingNotifications = 60

    private let calculator: BossScheduleCalculator

    public init(calculator: BossScheduleCalculator = BossScheduleCalculator()) {
        self.calculator = calculator
    }

    public func plan(
        region: BossRegion,
        alarmSettings: [Boss: BossAlarmSetting],
        characters: [BossLocation: CharacterAssignment],
        now: Date,
        displayTimeZone: TimeZone = .current,
        maxCount: Int = defaultMaxPendingNotifications
    ) -> [PlannedBossNotification] {
        let enabledBosses = Set(alarmSettings.values.filter { !$0.activeAlarms.isEmpty }.map(\.boss))
        guard !enabledBosses.isEmpty else { return [] }

        let timeFormatter = DateFormatter()
        timeFormatter.calendar = Calendar(identifier: .gregorian)
        timeFormatter.locale = Locale(identifier: "ko_KR")
        timeFormatter.timeZone = displayTimeZone
        timeFormatter.dateFormat = "HH:mm"

        let occurrences = calculator.spawns(region: region, from: now, daysAhead: 7)
        var planned: [PlannedBossNotification] = []

        for occurrence in occurrences {
            guard enabledBosses.contains(occurrence.boss),
                  let setting = alarmSettings[occurrence.boss] else {
                continue
            }

            let spawnTimeText = timeFormatter.string(from: occurrence.spawnDate)
            let assignedCharacter = characters[occurrence.boss.location]

            for alarm in setting.activeAlarms {
                let fireDate = occurrence.spawnDate.addingTimeInterval(TimeInterval(-alarm.minutesBefore * 60))
                guard fireDate > now else { continue }

                let orderLabel = setting.activeAlarms.count > 1 ? " (\(alarm.order)차)" : ""
                let title = "\(occurrence.boss.name) \(alarm.minutesBefore)분 전\(orderLabel)"

                var bodyParts = [
                    "\(occurrence.boss.location.name)",
                    "\(spawnTimeText) 출현"
                ]
                if let assignedCharacter {
                    bodyParts.append("캐릭터: \(assignedCharacter.displayLabel)")
                }
                let body = bodyParts.joined(separator: " · ")

                let id = "\(PlannedBossNotification.idPrefix)\(occurrence.id).\(alarm.minutesBefore)m"
                planned.append(
                    PlannedBossNotification(
                        id: id,
                        boss: occurrence.boss,
                        alarmOrder: alarm.order,
                        minutesBefore: alarm.minutesBefore,
                        spawnDate: occurrence.spawnDate,
                        fireDate: fireDate,
                        title: title,
                        body: body
                    )
                )
            }
        }

        return planned
            .sorted { lhs, rhs in
                if lhs.fireDate != rhs.fireDate {
                    return lhs.fireDate < rhs.fireDate
                }
                return lhs.id < rhs.id
            }
            .prefix(maxCount)
            .map { $0 }
    }
}
