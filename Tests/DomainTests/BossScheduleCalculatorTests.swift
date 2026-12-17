import Domain
import Foundation
import XCTest

final class BossScheduleCalculatorTests: XCTestCase {
    private let calculator = BossScheduleCalculator()

    func testRegionsHaveDistinctSchedules() {
        let krSlots = BossTimetable.slots(for: .kr)
        let naSlots = BossTimetable.slots(for: .na)
        let euSlots = BossTimetable.slots(for: .eu)

        XCTAssertNotEqual(krSlots, naSlots)
        XCTAssertNotEqual(krSlots, euSlots)
        XCTAssertNotEqual(naSlots, euSlots)

        // KR includes daily Rawr-Rawr at 19:30 KST
        let krRawrRawrCount = krSlots.filter { $0.bosses.contains(.rawrRawr) }.count
        XCTAssertEqual(krRawrRawrCount, 7)
    }

    func testKRWednesdayMaintenanceAndSaturdayConquestSkips() {
        let wedSlots = BossTimetable.slots(for: .kr, weekday: .wednesday)
        XCTAssertFalse(wedSlots.contains { $0.hour == 11 && $0.minute == 0 })

        let satSlots = BossTimetable.slots(for: .kr, weekday: .saturday)
        XCTAssertFalse(satSlots.contains { $0.hour >= 20 })
    }

    func testNextVellSpawnInKR() throws {
        // Wednesday 2026-12-16 23:00 KST -> next Vell is Thursday 2026-12-17 00:15 KST
        let now = try makeDate(year: 2026, month: 12, day: 16, hour: 23, minute: 0, timeZone: BossRegion.kr.timeZone)
        let nextVell = calculator.nextSpawn(for: .vell, region: .kr, after: now)

        let expected = try makeDate(year: 2026, month: 12, day: 17, hour: 0, minute: 15, timeZone: BossRegion.kr.timeZone)
        XCTAssertEqual(nextVell?.spawnDate, expected)
    }

    func testActiveSpawnWindowRespectsDespawnDuration() throws {
        // Wednesday 2026-12-16 19:00 KST: Quint & Muraka spawn (15 min despawn)
        let at1910 = try makeDate(year: 2026, month: 12, day: 16, hour: 19, minute: 10, timeZone: BossRegion.kr.timeZone)
        let activeAt1910 = calculator.activeSpawns(region: .kr, at: at1910).map(\.boss)
        XCTAssertTrue(activeAt1910.contains(.quint))
        XCTAssertTrue(activeAt1910.contains(.muraka))

        let at1920 = try makeDate(year: 2026, month: 12, day: 16, hour: 19, minute: 20, timeZone: BossRegion.kr.timeZone)
        let activeAt1920 = calculator.activeSpawns(region: .kr, at: at1920).map(\.boss)
        XCTAssertFalse(activeAt1920.contains(.quint))
        XCTAssertFalse(activeAt1920.contains(.muraka))
    }

    func testUpcomingGroupedSpawnsCombineSimultaneousBosses() throws {
        // Monday 2026-12-14 01:00 KST -> next slot is 02:00 KST with Kzarka + Bulgasal
        let now = try makeDate(year: 2026, month: 12, day: 14, hour: 1, minute: 0, timeZone: BossRegion.kr.timeZone)
        let upcoming = calculator.upcomingGroupedSpawns(region: .kr, after: now, limit: 3)

        let first = try XCTUnwrap(upcoming.first)
        XCTAssertEqual(Set(first.bosses), Set([.kzarka, .bulgasal]))
    }

    private func makeDate(
        year: Int,
        month: Int,
        day: Int,
        hour: Int,
        minute: Int,
        timeZone: TimeZone
    ) throws -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        let components = DateComponents(year: year, month: month, day: day, hour: hour, minute: minute)
        return try XCTUnwrap(calendar.date(from: components))
    }
}
