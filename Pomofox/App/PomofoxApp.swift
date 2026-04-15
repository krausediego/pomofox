import SwiftUI

@main
struct PomofoxApp: App {
    @StateObject private var viewModel = TimerViewModel()

    var body: some Scene {
        MenuBarExtra {
            TimerView(viewModel: viewModel)
        } label: {
            HStack {
                Image("fox-icon-mini")
                if viewModel.isRunning {
                    Text(viewModel.menuBarTitle)
                        .font(.system(size: 12, weight: .medium, design: .monospaced))
                        .fixedSize()
                }
            }
            .fixedSize()
        }
        .menuBarExtraStyle(.window)
    }
}
