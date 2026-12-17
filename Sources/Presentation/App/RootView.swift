import SwiftUI

public struct RootView: View {
    @Environment(BossBellViewModel.self) private var viewModel

    public init() {}

    public var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("다가오는 보스", systemImage: "bell.badge")
                }

            TimetableView()
                .tabItem {
                    Label("시간표", systemImage: "calendar")
                }

            CharactersView()
                .tabItem {
                    Label("부캐 배치", systemImage: "person.2")
                }

            SettingsView()
                .tabItem {
                    Label("설정", systemImage: "gearshape")
                }
        }
        .task {
            await viewModel.refreshNotificationState()
        }
    }
}
