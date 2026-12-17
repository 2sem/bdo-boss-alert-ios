import Data
import Domain
import Foundation
import XCTest

final class UserDefaultsPreferencesRepositoryTests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!
    private var repository: UserDefaultsPreferencesRepository!

    override func setUp() {
        super.setUp()
        suiteName = "com.2sem.bossbell.tests.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)!
        repository = UserDefaultsPreferencesRepository(defaults: defaults)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        super.tearDown()
    }

    func testRegionDefaultsToKRAndPersists() {
        XCTAssertEqual(repository.loadRegion(), .kr)
        repository.saveRegion(.na)
        XCTAssertEqual(repository.loadRegion(), .na)
    }

    func testCharacterAssignmentsPersistWithOptionalFields() {
        let assignments: [BossLocation: CharacterAssignment] = [
            .garmothNest: CharacterAssignment(location: .garmothNest, characterName: nil, characterClass: "위치"),
            .vellsRealm: CharacterAssignment(location: .vellsRealm, characterName: "벨항해사", characterClass: "커세어", memo: "중범선 대기"),
        ]
        repository.saveCharacters(assignments)
        let loaded = repository.loadCharacters()

        XCTAssertEqual(loaded, assignments)
    }

    func testAlarmSettingsPersistAndReset() {
        let settings: [Boss: BossAlarmSetting] = [
            .vell: BossAlarmSetting(boss: .vell, isEnabled: true, firstAlarmMinutesBefore: 30, secondAlarmMinutesBefore: 10),
            .garmoth: BossAlarmSetting(boss: .garmoth, isEnabled: true, firstAlarmMinutesBefore: 15, secondAlarmMinutesBefore: nil),
        ]
        repository.saveAlarmSettings(settings)
        XCTAssertEqual(repository.loadAlarmSettings(), settings)

        repository.reset()
        XCTAssertEqual(repository.loadRegion(), .kr)
        XCTAssertTrue(repository.loadCharacters().isEmpty)
        XCTAssertTrue(repository.loadAlarmSettings().isEmpty)
    }
}
