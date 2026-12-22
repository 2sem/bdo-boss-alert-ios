import Domain
import SwiftUI

public struct HomeView: View {
    @Environment(BossBellViewModel.self) private var viewModel

    private enum FilterMode: String, CaseIterable, Identifiable {
        case all = "전체"
        case alarmed = "알림 켠 보스"
        case assigned = "부캐 배치"

        var id: String { rawValue }
    }

    @State private var filter: FilterMode = .all
    @State private var selectedBoss: Boss?

    public init() {}

    public var body: some View {
        NavigationStack {
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                let now = context.date
                let active = viewModel.activeSpawns(at: now)
                let upcoming = filteredSpawns(viewModel.upcomingSpawns(after: now, limit: 16))

                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        if viewModel.permissionState == .denied && viewModel.enabledAlarmBossCount > 0 {
                            deniedPermissionBanner
                        }

                        if !active.isEmpty {
                            activeBossCard(active, now: now)
                        }

                        if let next = viewModel.upcomingSpawns(after: now, limit: 1).first {
                            nextSpawnHeroCard(next, now: now)
                        }

                        Picker("필터", selection: $filter) {
                            ForEach(FilterMode.allCases) { mode in
                                Text(verbatim: mode.rawValue).tag(mode)
                            }
                        }
                        .pickerStyle(.segmented)

                        VStack(alignment: .leading, spacing: 10) {
                            Text("다가오는 출현")
                                .font(.headline)

                            if upcoming.isEmpty {
                                ContentUnavailableView(
                                    "조건에 맞는 우두머리가 없어요",
                                    systemImage: "bell.slash",
                                    description: Text("보스를 눌러 알림이나 부캐를 설정해 보세요.")
                                )
                                .padding(.vertical, 24)
                            } else {
                                ForEach(upcoming) { group in
                                    upcomingRow(group, now: now)
                                }
                            }
                        }
                    }
                    .padding()
                }
                .background(Color(.systemGroupedBackground))
            }
            .navigationTitle("우두머리 벨")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        ForEach(BossRegion.allCases) { region in
                            Button {
                                viewModel.selectRegion(region)
                            } label: {
                                if viewModel.region == region {
                                    Label(region.displayName, systemImage: "checkmark")
                                } else {
                                    Text(verbatim: region.displayName)
                                }
                            }
                        }
                    } label: {
                        Text(verbatim: viewModel.region.shortName)
                            .font(.caption.weight(.bold))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color.accentColor.opacity(0.15), in: Capsule())
                    }
                }
            }
            .sheet(item: $selectedBoss) { boss in
                BossDetailSheet(boss: boss)
                    .environment(viewModel)
            }
        }
    }

    private func filteredSpawns(_ spawns: [GroupedBossSpawn]) -> [GroupedBossSpawn] {
        switch filter {
        case .all:
            return spawns
        case .alarmed:
            return spawns.compactMap { group in
                let matched = group.bosses.filter { !viewModel.alarmSetting(for: $0).activeAlarms.isEmpty }
                return matched.isEmpty ? nil : GroupedBossSpawn(spawnDate: group.spawnDate, region: group.region, bosses: matched)
            }
        case .assigned:
            return spawns.compactMap { group in
                let matched = group.bosses.filter { viewModel.character(for: $0.location) != nil }
                return matched.isEmpty ? nil : GroupedBossSpawn(spawnDate: group.spawnDate, region: group.region, bosses: matched)
            }
        }
    }

    private var deniedPermissionBanner: some View {
        HStack(spacing: 10) {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundStyle(.orange)
            Text("시스템 설정에서 알림 권한이 꺼져 있어요. 설정에서 알림을 허용해 주세요.")
                .font(.caption)
                .foregroundStyle(.primary)
            Spacer()
        }
        .padding(12)
        .background(Color.orange.opacity(0.14), in: RoundedRectangle(cornerRadius: 12))
    }

    private func activeBossCard(_ active: [BossSpawnOccurrence], now: Date) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Label("현재 출현 중", systemImage: "flame.fill")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(.red)
                Spacer()
                Text("소멸 전 토벌 가능")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            ForEach(active) { item in
                Button {
                    selectedBoss = item.boss
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(verbatim: item.boss.name)
                                .font(.headline)
                                .foregroundStyle(.primary)
                            Text(verbatim: "\(item.boss.location.name) · \(item.boss.location.territory)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        if let char = viewModel.character(for: item.boss.location) {
                            Text(verbatim: char.displayLabel)
                                .font(.caption.weight(.semibold))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.accentColor.opacity(0.15), in: Capsule())
                        }
                    }
                    .padding(10)
                    .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
            }
        }
        .padding()
        .background(Color.red.opacity(0.08), in: RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(Color.red.opacity(0.25), lineWidth: 1)
        )
    }

    private func nextSpawnHeroCard(_ next: GroupedBossSpawn, now: Date) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("다음 우두머리")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)
                Spacer()
                Text(verbatim: BossStyle.formatLocalDayAndTime(next.spawnDate))
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
            }

            Text(verbatim: BossStyle.formatCountdown(from: now, to: next.spawnDate))
                .font(.system(size: 38, weight: .bold, design: .rounded).monospacedDigit())
                .foregroundStyle(.primary)

            VStack(spacing: 8) {
                ForEach(next.bosses) { boss in
                    Button {
                        selectedBoss = boss
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: BossStyle.symbolName(for: boss))
                                .foregroundStyle(BossStyle.color(for: boss))
                                .frame(width: 28, height: 28)
                                .background(BossStyle.color(for: boss).opacity(0.15), in: RoundedRectangle(cornerRadius: 8))

                            VStack(alignment: .leading, spacing: 2) {
                                HStack(spacing: 6) {
                                    Text(verbatim: boss.name)
                                        .font(.headline)
                                        .foregroundStyle(.primary)
                                    if !viewModel.alarmSetting(for: boss).activeAlarms.isEmpty {
                                        Text(verbatim: viewModel.alarmSetting(for: boss).summaryText)
                                            .font(.caption2.weight(.semibold))
                                            .foregroundStyle(.orange)
                                    }
                                }
                                Text(verbatim: "\(boss.location.name) (\(boss.location.territory))")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            if let char = viewModel.character(for: boss.location) {
                                Label {
                                    Text(verbatim: char.displayLabel)
                                        .font(.caption.weight(.medium))
                                } icon: {
                                    Image(systemName: "person.fill")
                                        .font(.caption2)
                                }
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.accentColor.opacity(0.14), in: Capsule())
                                .foregroundStyle(Color.accentColor)
                            } else {
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundStyle(.tertiary)
                            }
                        }
                        .padding(10)
                        .background(Color(.tertiarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 18))
    }

    private func upcomingRow(_ group: GroupedBossSpawn, now: Date) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(verbatim: BossStyle.formatLocalDayAndTime(group.spawnDate))
                    .font(.subheadline.weight(.semibold))
                Spacer()
                Text(verbatim: BossStyle.formatCountdown(from: now, to: group.spawnDate))
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.secondary)
            }

            HStack(spacing: 8) {
                ForEach(group.bosses) { boss in
                    Button {
                        selectedBoss = boss
                    } label: {
                        BossPill(
                            boss: boss,
                            hasAlarm: !viewModel.alarmSetting(for: boss).activeAlarms.isEmpty,
                            characterLabel: viewModel.character(for: boss.location)?.displayLabel
                        )
                    }
                    .buttonStyle(.plain)
                }
                Spacer(minLength: 0)
            }
        }
        .padding(12)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 14))
    }
}
