import Domain
import Foundation
import UserNotifications

public struct LocalBossNotificationScheduler: BossNotificationScheduler {
    public init() {}

    public func permissionState() async -> NotificationPermissionState {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        switch settings.authorizationStatus {
        case .authorized, .provisional, .ephemeral:
            return .authorized
        case .denied:
            return .denied
        case .notDetermined:
            return .notDetermined
        @unknown default:
            return .notDetermined
        }
    }

    public func requestAuthorization() async -> Bool {
        let center = UNUserNotificationCenter.current()
        switch await permissionState() {
        case .authorized:
            return true
        case .denied:
            return false
        case .notDetermined:
            return (try? await center.requestAuthorization(options: [.alert, .sound])) ?? false
        }
    }

    public func replace(with notifications: [PlannedBossNotification]) async {
        let center = UNUserNotificationCenter.current()
        let pendingIds = await center.pendingNotificationRequests()
            .map(\.identifier)
            .filter { $0.hasPrefix(PlannedBossNotification.idPrefix) }
        center.removePendingNotificationRequests(withIdentifiers: pendingIds)

        let calendar = Calendar(identifier: .gregorian)
        for notification in notifications {
            let content = UNMutableNotificationContent()
            content.title = notification.title
            content.body = notification.body
            content.sound = .default

            let components = calendar.dateComponents(
                [.year, .month, .day, .hour, .minute, .second],
                from: notification.fireDate
            )
            let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
            let request = UNNotificationRequest(
                identifier: notification.id,
                content: content,
                trigger: trigger
            )
            try? await center.add(request)
        }
    }
}
