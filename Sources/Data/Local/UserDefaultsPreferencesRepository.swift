import Domain
import Foundation

public final class UserDefaultsPreferencesRepository: UserPreferencesRepository, @unchecked Sendable {
    private enum Keys {
        static let region = "bossbell.region"
        static let characters = "bossbell.characters"
        static let alarms = "bossbell.alarms"
    }

    private let defaults: UserDefaults
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    public init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    public func loadRegion() -> BossRegion {
        guard let raw = defaults.string(forKey: Keys.region),
              let region = BossRegion(rawValue: raw) else {
            return .kr
        }
        return region
    }

    public func saveRegion(_ region: BossRegion) {
        defaults.set(region.rawValue, forKey: Keys.region)
    }

    public func loadCharacters() -> [BossLocation: CharacterAssignment] {
        guard let data = defaults.data(forKey: Keys.characters),
              let list = try? decoder.decode([CharacterAssignment].self, from: data) else {
            return [:]
        }
        return Dictionary(uniqueKeysWithValues: list.map { ($0.location, $0) })
    }

    public func saveCharacters(_ characters: [BossLocation: CharacterAssignment]) {
        let sorted = characters.values.sorted { $0.location.rawValue < $1.location.rawValue }
        guard let data = try? encoder.encode(sorted) else { return }
        defaults.set(data, forKey: Keys.characters)
    }

    public func loadAlarmSettings() -> [Boss: BossAlarmSetting] {
        guard let data = defaults.data(forKey: Keys.alarms),
              let list = try? decoder.decode([BossAlarmSetting].self, from: data) else {
            return [:]
        }
        return Dictionary(uniqueKeysWithValues: list.map { ($0.boss, $0) })
    }

    public func saveAlarmSettings(_ settings: [Boss: BossAlarmSetting]) {
        let sorted = settings.values.sorted { $0.boss.rawValue < $1.boss.rawValue }
        guard let data = try? encoder.encode(sorted) else { return }
        defaults.set(data, forKey: Keys.alarms)
    }

    public func reset() {
        defaults.removeObject(forKey: Keys.region)
        defaults.removeObject(forKey: Keys.characters)
        defaults.removeObject(forKey: Keys.alarms)
    }
}
