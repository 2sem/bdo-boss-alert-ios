import Data
import Domain
import Foundation
import Presentation

@MainActor
enum AppContainer {
    static func makeViewModel() -> BossBellViewModel {
        let preferences = UserDefaultsPreferencesRepository()
        if ProcessInfo.processInfo.arguments.contains("-resetForUITests") {
            preferences.reset()
        }
        return BossBellViewModel(
            preferences: preferences,
            scheduler: LocalBossNotificationScheduler()
        )
    }
}
