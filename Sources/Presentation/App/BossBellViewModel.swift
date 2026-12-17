import Domain
import Foundation
import Observation

@MainActor
@Observable
public final class BossBellViewModel {
    public var region: BossRegion
    public var characters: [BossLocation: CharacterAssignment]
    public var alarmSettings: [Boss: BossAlarmSetting]
    public var permissionState: NotificationPermissionState = .notDetermined
    public var scheduledNotificationCount: Int = 0

    private let preferences: UserPreferencesRepository
    private let scheduler: BossNotificationScheduler
    private let calculator: BossScheduleCalculator
    private let planner: BossNotificationPlanner
    private let clock: @Sendable () -> Date

    public init(
        preferences: UserPreferencesRepository,
        scheduler: BossNotificationScheduler,
        calculator: BossScheduleCalculator = BossScheduleCalculator(),
        planner: BossNotificationPlanner = BossNotificationPlanner(),
        now: @escaping @Sendable () -> Date = { Date() }
    ) {
        self.preferences = preferences
        self.scheduler = scheduler
        self.calculator = calculator
        self.planner = planner
        self.clock = now

        self.region = preferences.loadRegion()
        self.characters = preferences.loadCharacters()
        self.alarmSettings = preferences.loadAlarmSettings()
    }

    public func currentNow() -> Date {
        clock()
    }

    public func refreshNotificationState() async {
        permissionState = await scheduler.permissionState()
        await syncNotifications()
    }

    public func selectRegion(_ newRegion: BossRegion) {
        guard region != newRegion else { return }
        region = newRegion
        preferences.saveRegion(newRegion)
        Task { await syncNotifications() }
    }

    public func alarmSetting(for boss: Boss) -> BossAlarmSetting {
        alarmSettings[boss] ?? BossAlarmSetting.defaultSetting(for: boss, isEnabled: false)
    }

    public func updateAlarmSetting(_ setting: BossAlarmSetting) {
        alarmSettings[setting.boss] = setting
        preferences.saveAlarmSettings(alarmSettings)
        Task {
            if setting.isEnabled {
                let granted = await scheduler.requestAuthorization()
                permissionState = await scheduler.permissionState()
                if !granted {
                    scheduledNotificationCount = 0
                    return
                }
            }
            await syncNotifications()
        }
    }

    public func saveCharacter(_ assignment: CharacterAssignment) {
        characters[assignment.location] = assignment
        preferences.saveCharacters(characters)
        Task { await syncNotifications() }
    }

    public func removeCharacter(at location: BossLocation) {
        characters.removeValue(forKey: location)
        preferences.saveCharacters(characters)
        Task { await syncNotifications() }
    }

    public func character(for location: BossLocation) -> CharacterAssignment? {
        characters[location]
    }

    public func activeSpawns(at now: Date) -> [BossSpawnOccurrence] {
        calculator.activeSpawns(region: region, at: now)
    }

    public func upcomingSpawns(after now: Date, limit: Int = 14) -> [GroupedBossSpawn] {
        calculator.upcomingGroupedSpawns(region: region, after: now, limit: limit)
    }

    public func nextSpawn(for boss: Boss, after now: Date) -> BossSpawnOccurrence? {
        calculator.nextSpawn(for: boss, region: region, after: now)
    }

    public func currentRegionWeekday(at now: Date) -> BossWeekday {
        calculator.currentWeekday(for: region, at: now)
    }

    public func slots(for weekday: BossWeekday) -> [WeeklySpawnSlot] {
        BossTimetable.slots(for: region, weekday: weekday)
    }

    public var enabledAlarmBossCount: Int {
        alarmSettings.values.filter { !$0.activeAlarms.isEmpty }.count
    }

    public var assignedCharacterCount: Int {
        characters.count
    }

    public func syncNotifications() async {
        let planned = planner.plan(
            region: region,
            alarmSettings: alarmSettings,
            characters: characters,
            now: clock()
        )
        scheduledNotificationCount = planned.count
        await scheduler.replace(with: planned)
    }
}
