import Presentation
import SwiftUI

@main
struct BossBellApp: App {
    @State private var viewModel = AppContainer.makeViewModel()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(viewModel)
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active {
                Task { await viewModel.refreshNotificationState() }
            }
        }
    }
}
