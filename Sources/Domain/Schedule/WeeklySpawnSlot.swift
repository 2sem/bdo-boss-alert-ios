import Foundation

public struct WeeklySpawnSlot: Equatable, Hashable, Codable, Sendable, Identifiable {
    public let weekday: BossWeekday
    public let hour: Int
    public let minute: Int
    public let bosses: [Boss]

    public var id: String {
        "\(weekday.rawValue)-\(String(format: "%02d:%02d", hour, minute))"
    }

    public var formattedTime: String {
        String(format: "%02d:%02d", hour, minute)
    }

    public var minutesSinceMidnight: Int {
        hour * 60 + minute
    }

    public init(weekday: BossWeekday, hour: Int, minute: Int, bosses: [Boss]) {
        self.weekday = weekday
        self.hour = hour
        self.minute = minute
        self.bosses = bosses
    }
}

public struct BossSpawnOccurrence: Equatable, Hashable, Sendable, Identifiable {
    public let id: String
    public let boss: Boss
    public let spawnDate: Date
    public let region: BossRegion

    public init(boss: Boss, spawnDate: Date, region: BossRegion) {
        self.boss = boss
        self.spawnDate = spawnDate
        self.region = region
        self.id = "\(region.rawValue)-\(Int(spawnDate.timeIntervalSince1970))-\(boss.rawValue)"
    }

    public func isActive(at now: Date) -> Bool {
        let elapsed = now.timeIntervalSince(spawnDate)
        return elapsed >= 0 && elapsed < TimeInterval(boss.despawnMinutes * 60)
    }
}

public struct GroupedBossSpawn: Equatable, Hashable, Sendable, Identifiable {
    public let spawnDate: Date
    public let region: BossRegion
    public let bosses: [Boss]

    public var id: String {
        "\(region.rawValue)-\(Int(spawnDate.timeIntervalSince1970))"
    }

    public init(spawnDate: Date, region: BossRegion, bosses: [Boss]) {
        self.spawnDate = spawnDate
        self.region = region
        self.bosses = bosses
    }
}
