import Domain
import Foundation
import XCTest

final class BossNotificationPlannerTests: XCTestCase {
    private let planner = BossNotificationPlanner()

    func testFirstAndSecondAlarmsPlannedWithCharacterLabel() throws {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = BossRegion.kr.timeZone
        // Monday 2026-12-14 13:00 KST -> Garmoth spawns at 14:00 KST
        let now = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 12, day: 14, hour: 13, minute: 0)))

        let alarms: [Boss: BossAlarmSetting] = [
            .garmoth: BossAlarmSetting(
                boss: .garmoth,
                isEnabled: true,
                firstAlarmMinutesBefore: 20,
                secondAlarmMinutesBefore: 5
            )
        ]
        let characters: [BossLocation: CharacterAssignment] = [
            .garmothNest: CharacterAssignment(
                location: .garmothNest,
                characterName: "가모스부캐",
                characterClass: "위치"
            )
        ]

        let planned = planner.plan(
            region: .kr,
            alarmSettings: alarms,
            characters: characters,
            now: now,
            displayTimeZone: BossRegion.kr.timeZone,
            maxCount: 2
        )

        XCTAssertEqual(planned.count, 2)
        XCTAssertEqual(planned[0].minutesBefore, 20)
        XCTAssertEqual(planned[1].minutesBefore, 5)
        XCTAssertTrue(planned[0].body.contains("가모스부캐 (위치)"))
        XCTAssertTrue(planned[0].body.contains("가모스의 둥지"))
    }

    func testCharacterWithoutNameUsesClassOrFallbackLabel() {
        let withClassOnly = CharacterAssignment(location: .serendiaShrine, characterName: "   ", characterClass: "샤이")
        XCTAssertEqual(withClassOnly.displayLabel, "샤이 부캐")

        let unnamed = CharacterAssignment(location: .vellsRealm, characterName: nil, characterClass: nil)
        XCTAssertEqual(unnamed.displayLabel, "배치된 캐릭터")
    }

    func testPlannerRespectsMaxPendingNotificationsCap() throws {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = BossRegion.kr.timeZone
        let now = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 12, day: 14, hour: 0, minute: 0)))

        var allAlarms: [Boss: BossAlarmSetting] = [:]
        for boss in Boss.allCases {
            allAlarms[boss] = BossAlarmSetting(
                boss: boss,
                isEnabled: true,
                firstAlarmMinutesBefore: 15,
                secondAlarmMinutesBefore: 5
            )
        }

        let planned = planner.plan(
            region: .kr,
            alarmSettings: allAlarms,
            characters: [:],
            now: now,
            displayTimeZone: BossRegion.kr.timeZone,
            maxCount: 60
        )

        XCTAssertEqual(planned.count, 60)
        XCTAssertTrue(zip(planned, planned.dropFirst()).allSatisfy { $0.fireDate <= $1.fireDate })
    }

    func testDuplicateFirstAndSecondMinutesAreDeduplicated() {
        let setting = BossAlarmSetting(
            boss: .vell,
            isEnabled: true,
            firstAlarmMinutesBefore: 15,
            secondAlarmMinutesBefore: 15
        )
        XCTAssertEqual(setting.activeAlarms.count, 1)
        XCTAssertEqual(setting.activeAlarms.first?.minutesBefore, 15)
    }
}
