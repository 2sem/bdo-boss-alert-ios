import Domain
import SwiftUI

public struct TimetableView: View {
    @Environment(BossBellViewModel.self) private var viewModel

    @State private var selectedWeekday: BossWeekday = .monday
    @State private var selectedBoss: Boss?
    @State private var didInitializeWeekday = false

    public init() {}

    public var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                regionHeader
                weekdayBar
                Divider()
                scheduleList
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("주간 시간표")
            .onAppear {
                if !didInitializeWeekday {
                    selectedWeekday = viewModel.currentRegionWeekday(at: viewModel.currentNow())
                    didInitializeWeekday = true
                }
            }
            .sheet(item: $selectedBoss) { boss in
                BossDetailSheet(boss: boss)
                    .environment(viewModel)
            }
        }
    }

    private var regionHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(verbatim: "\(viewModel.region.displayName) · \(viewModel.region.timeZoneLabel)")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.primary)
                Text(verbatim: "보스를 누르면 1차·2차 알림과 부캐를 설정할 수 있어요")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Menu {
                ForEach(BossRegion.allCases) { region in
                    Button(region.displayName) {
                        viewModel.selectRegion(region)
                    }
                }
            } label: {
                Label("권역 변경", systemImage: "globe")
                    .font(.caption.weight(.medium))
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }

    private var weekdayBar: some View {
        HStack(spacing: 6) {
            ForEach(BossWeekday.mondayFirstOrder) { day in
                let isSelected = selectedWeekday == day
                Button {
                    selectedWeekday = day
                } label: {
                    Text(verbatim: day.shortKorean)
                        .font(.subheadline.weight(isSelected ? .bold : .medium))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(isSelected ? Color.accentColor : Color(.secondarySystemGroupedBackground))
                        .foregroundStyle(isSelected ? .white : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal)
        .padding(.bottom, 10)
    }

    private var scheduleList: some View {
        let slots = viewModel.slots(for: selectedWeekday)
        return ScrollView {
            LazyVStack(spacing: 10) {
                ForEach(slots) { slot in
                    HStack(alignment: .top, spacing: 12) {
                        Text(verbatim: slot.formattedTime)
                            .font(.headline.monospacedDigit())
                            .frame(width: 56, alignment: .leading)
                            .padding(.top, 6)

                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(slot.bosses) { boss in
                                Button {
                                    selectedBoss = boss
                                } label: {
                                    HStack(spacing: 10) {
                                        BossAvatar(boss: boss, size: 40, cornerRadius: 9)
                                        VStack(alignment: .leading, spacing: 2) {
                                            HStack(spacing: 6) {
                                                Text(verbatim: boss.name)
                                                    .font(.subheadline.weight(.semibold))
                                                    .foregroundStyle(.primary)
                                                if !viewModel.alarmSetting(for: boss).activeAlarms.isEmpty {
                                                    Image(systemName: "bell.fill")
                                                        .font(.caption2)
                                                        .foregroundStyle(.orange)
                                                }
                                            }
                                            Text(verbatim: "\(boss.location.name) · \(boss.location.territory)")
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        if let char = viewModel.character(for: boss.location) {
                                            Text(verbatim: char.displayLabel)
                                                .font(.caption2.weight(.semibold))
                                                .padding(.horizontal, 8)
                                                .padding(.vertical, 4)
                                                .background(Color.accentColor.opacity(0.14), in: Capsule())
                                                .foregroundStyle(Color.accentColor)
                                        }
                                    }
                                    .padding(10)
                                    .background(BossStyle.color(for: boss).opacity(0.08), in: RoundedRectangle(cornerRadius: 10))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding(12)
                    .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding()
        }
    }
}
