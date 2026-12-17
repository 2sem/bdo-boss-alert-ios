import Foundation

public enum NotificationPermissionState: Equatable, Sendable {
    case notDetermined
    case authorized
    case denied
}

public protocol UserPreferencesRepository: Sendable {
    func loadRegion() -> BossRegion
    func saveRegion(_ region: BossRegion)

    func loadCharacters() -> [BossLocation: CharacterAssignment]
    func saveCharacters(_ characters: [BossLocation: CharacterAssignment])

    func loadAlarmSettings() -> [Boss: BossAlarmSetting]
    func saveAlarmSettings(_ settings: [Boss: BossAlarmSetting])
}

public protocol BossNotificationScheduler: Sendable {
    func permissionState() async -> NotificationPermissionState
    func requestAuthorization() async -> Bool
    func replace(with notifications: [PlannedBossNotification]) async
}
