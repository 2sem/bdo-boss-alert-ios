import Foundation

public struct BossScheduleCalculator: Sendable {
    public init() {}

    public func upcomingGroupedSpawns(
        region: BossRegion,
        after now: Date,
        limit: Int = 12
    ) -> [GroupedBossSpawn] {
        let occurrences = spawns(region: region, from: now, daysAhead: 8)
            .filter { $0.spawnDate > now }

        var grouped: [Date: [Boss]] = [:]
        for occurrence in occurrences {
            grouped[occurrence.spawnDate, default: []].append(occurrence.boss)
        }

        return grouped
            .map { GroupedBossSpawn(spawnDate: $0.key, region: region, bosses: $0.value) }
            .sorted { $0.spawnDate < $1.spawnDate }
            .prefix(limit)
            .map { $0 }
    }

    public func activeSpawns(region: BossRegion, at now: Date) -> [BossSpawnOccurrence] {
        let windowStart = now.addingTimeInterval(-35 * 60)
        return spawns(region: region, from: windowStart, daysAhead: 2)
            .filter { $0.isActive(at: now) }
            .sorted { $0.spawnDate < $1.spawnDate }
    }

    public func nextSpawn(
        for boss: Boss,
        region: BossRegion,
        after now: Date
    ) -> BossSpawnOccurrence? {
        spawns(region: region, from: now, daysAhead: 8)
            .first { $0.boss == boss && $0.spawnDate > now }
    }

    public func spawns(
        region: BossRegion,
        from startDate: Date,
        daysAhead: Int
    ) -> [BossSpawnOccurrence] {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = region.timeZone

        let startOfFirstDay = calendar.startOfDay(for: startDate)
        let slotsByWeekday = Dictionary(grouping: BossTimetable.slots(for: region), by: \.weekday)
        var results: [BossSpawnOccurrence] = []

        for dayOffset in 0...daysAhead {
            guard let dayDate = calendar.date(byAdding: .day, value: dayOffset, to: startOfFirstDay) else {
                continue
            }
            let weekdayNumber = calendar.component(.weekday, from: dayDate)
            guard let weekday = BossWeekday(rawValue: weekdayNumber),
                  let daySlots = slotsByWeekday[weekday] else {
                continue
            }
            let dayComponents = calendar.dateComponents([.year, .month, .day], from: dayDate)

            for slot in daySlots {
                var components = DateComponents()
                components.timeZone = region.timeZone
                components.year = dayComponents.year
                components.month = dayComponents.month
                components.day = dayComponents.day
                components.hour = slot.hour
                components.minute = slot.minute
                components.second = 0

                guard let spawnDate = calendar.date(from: components) else { continue }
                for boss in slot.bosses {
                    results.append(BossSpawnOccurrence(boss: boss, spawnDate: spawnDate, region: region))
                }
            }
        }

        return results.sorted { lhs, rhs in
            if lhs.spawnDate != rhs.spawnDate {
                return lhs.spawnDate < rhs.spawnDate
            }
            return lhs.boss.rawValue < rhs.boss.rawValue
        }
    }

    public func currentWeekday(for region: BossRegion, at now: Date) -> BossWeekday {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = region.timeZone
        let weekdayNumber = calendar.component(.weekday, from: now)
        return BossWeekday(rawValue: weekdayNumber) ?? .monday
    }
}
