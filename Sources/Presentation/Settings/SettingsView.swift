import Domain
import SwiftUI

public struct SettingsView: View {
    @Environment(BossBellViewModel.self) private var viewModel

    @State private var selectedBoss: Boss?

    public init() {}

    public var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("서버 권역", selection: Binding(
                        get: { viewModel.region },
                        set: { viewModel.selectRegion($0) }
                    )) {
                        ForEach(BossRegion.allCases) { region in
                            Text(verbatim: region.displayName).tag(region)
                        }
                    }
                    Text(verbatim: viewModel.region.scheduleSummary)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                } header: {
                    Text("서버 시간표")
                } footer: {
                    Text("국가·권역별로 우두머리 시간표와 시간대가 다릅니다. 출현 시간은 기기 시간대로 자동 변환됩니다.")
                }

                Section {
                    HStack {
                        Text("알림 권한")
                        Spacer()
                        Text(verbatim: permissionText)
                            .foregroundStyle(permissionColor)
                    }
                    HStack {
                        Text("예약된 로컬 알림")
                        Spacer()
                        Text(verbatim: "\(viewModel.scheduledNotificationCount)건")
                            .foregroundStyle(.secondary)
                    }
                    Button("알림 지금 다시 동기화") {
                        Task { await viewModel.refreshNotificationState() }
                    }
                } header: {
                    Text("알림 상태")
                } footer: {
                    Text("iOS 로컬 알림 한도(64건)를 고려해 다가오는 최대 60건의 알림을 자동으로 유지합니다.")
                }

                Section("보스별 1차·2차 알림") {
                    ForEach(Boss.allCases) { boss in
                        let setting = viewModel.alarmSetting(for: boss)
                        Button {
                            selectedBoss = boss
                        } label: {
                            HStack(spacing: 10) {
                                BossAvatar(boss: boss, size: 28, cornerRadius: 6)
                                Text(verbatim: boss.name)
                                    .foregroundStyle(.primary)
                                Spacer()
                                Text(verbatim: setting.summaryText)
                                    .font(.caption)
                                    .foregroundStyle(setting.isEnabled ? .orange : .secondary)
                                Image(systemName: "chevron.right")
                                    .font(.caption2)
                                    .foregroundStyle(.tertiary)
                            }
                        }
                    }
                }

                Section("앱 정보") {
                    HStack {
                        Text("앱 이름")
                        Spacer()
                        Text("우두머리 벨 (BossBell)")
                            .foregroundStyle(.secondary)
                    }
                    HStack {
                        Text("버전")
                        Spacer()
                        Text(verbatim: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("설정")
            .sheet(item: $selectedBoss) { boss in
                BossDetailSheet(boss: boss)
                    .environment(viewModel)
            }
        }
    }

    private var permissionText: String {
        switch viewModel.permissionState {
        case .authorized: return "허용됨"
        case .denied: return "거부됨 (설정에서 변경)"
        case .notDetermined: return "요청 전"
        }
    }

    private var permissionColor: Color {
        switch viewModel.permissionState {
        case .authorized: return .green
        case .denied: return .red
        case .notDetermined: return .secondary
        }
    }
}
