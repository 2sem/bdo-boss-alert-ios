import Domain
import SwiftUI

public struct BossDetailSheet: View {
    @Environment(BossBellViewModel.self) private var viewModel
    @Environment(\.dismiss) private var dismiss

    public let boss: Boss

    @State private var isEnabled: Bool = false
    @State private var firstMinutes: Int = 15
    @State private var useSecondAlarm: Bool = true
    @State private var secondMinutes: Int = 5
    @State private var showCharacterEditor: Bool = false

    public init(boss: Boss) {
        self.boss = boss
    }

    public var body: some View {
        NavigationStack {
            Form {
                bossInfoSection
                characterSection
                alarmSection
            }
            .navigationTitle(boss.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("닫기") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("저장") {
                        saveAlarm()
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
            .onAppear {
                let current = viewModel.alarmSetting(for: boss)
                isEnabled = current.isEnabled
                firstMinutes = current.firstAlarmMinutesBefore ?? boss.defaultFirstAlarmMinutes
                if let second = current.secondAlarmMinutesBefore {
                    useSecondAlarm = true
                    secondMinutes = second
                } else {
                    useSecondAlarm = false
                    secondMinutes = boss.defaultSecondAlarmMinutes
                }
            }
            .sheet(isPresented: $showCharacterEditor) {
                CharacterEditorSheet(location: boss.location)
                    .environment(viewModel)
            }
        }
    }

    private var bossInfoSection: some View {
        Section("우두머리 정보") {
            HStack(spacing: 12) {
                Image(systemName: BossStyle.symbolName(for: boss))
                    .font(.title2)
                    .foregroundStyle(BossStyle.color(for: boss))
                    .frame(width: 40, height: 40)
                    .background(BossStyle.color(for: boss).opacity(0.14), in: RoundedRectangle(cornerRadius: 10))

                VStack(alignment: .leading, spacing: 3) {
                    Text(verbatim: "\(boss.fullName) (\(boss.englishName))")
                        .font(.headline)
                    Text(verbatim: "\(boss.location.territory) · \(boss.location.name)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }

            Label {
                Text(verbatim: boss.location.detailHint)
                    .font(.subheadline)
            } icon: {
                Image(systemName: "mappin.and.ellipse")
                    .foregroundStyle(.secondary)
            }

            if let next = viewModel.nextSpawn(for: boss, after: viewModel.currentNow()) {
                Label {
                    Text(verbatim: "다음 출현: \(BossStyle.formatLocalDayAndTime(next.spawnDate))")
                        .font(.subheadline)
                } icon: {
                    Image(systemName: "clock")
                        .foregroundStyle(.secondary)
                }
            }

            if let tip = boss.tipNote {
                Label {
                    Text(verbatim: tip)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                } icon: {
                    Image(systemName: "info.circle")
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    private var characterSection: some View {
        Section("배치된 캐릭터") {
            Button {
                showCharacterEditor = true
            } label: {
                HStack {
                    if let assigned = viewModel.character(for: boss.location) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(verbatim: assigned.displayLabel)
                                .font(.body.weight(.medium))
                                .foregroundStyle(.primary)
                            if let memo = assigned.memo {
                                Text(verbatim: memo)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    } else {
                        Text("배치된 캐릭터 없음")
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text(viewModel.character(for: boss.location) == nil ? "등록" : "수정")
                        .font(.subheadline)
                        .foregroundStyle(Color.accentColor)
                }
            }
        }
    }

    private var alarmSection: some View {
        Section {
            Toggle("출현 알림 받기", isOn: $isEnabled)

            if isEnabled {
                VStack(alignment: .leading, spacing: 8) {
                    Stepper("1차 알림: \(firstMinutes)분 전", value: $firstMinutes, in: BossAlarmSetting.allowedMinutesRange)
                    presetRow(selection: $firstMinutes, presets: [10, 15, 20, 30, 60])
                }
                .padding(.vertical, 2)

                Toggle("2차 알림 사용", isOn: $useSecondAlarm)

                if useSecondAlarm {
                    VStack(alignment: .leading, spacing: 8) {
                        Stepper("2차 알림: \(secondMinutes)분 전", value: $secondMinutes, in: BossAlarmSetting.allowedMinutesRange)
                        presetRow(selection: $secondMinutes, presets: [1, 3, 5, 10, 15])
                    }
                    .padding(.vertical, 2)
                }
            }
        } header: {
            Text("사전 알림 설정")
        } footer: {
            Text("1차·2차 알림을 각각 X분 전으로 설정할 수 있습니다. 배치한 캐릭터 이름이 알림 메시지에 함께 표시됩니다.")
        }
    }

    private func presetRow(selection: Binding<Int>, presets: [Int]) -> some View {
        HStack(spacing: 6) {
            ForEach(presets, id: \.self) { minutes in
                let isSelected = selection.wrappedValue == minutes
                Button {
                    selection.wrappedValue = minutes
                } label: {
                    Text(verbatim: "\(minutes)분")
                        .font(.caption.weight(isSelected ? .semibold : .regular))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(isSelected ? Color.accentColor.opacity(0.18) : Color(.secondarySystemFill))
                        .foregroundStyle(isSelected ? Color.accentColor : .primary)
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func saveAlarm() {
        let updated = BossAlarmSetting(
            boss: boss,
            isEnabled: isEnabled,
            firstAlarmMinutesBefore: firstMinutes,
            secondAlarmMinutesBefore: useSecondAlarm ? secondMinutes : nil
        )
        viewModel.updateAlarmSetting(updated)
    }
}
