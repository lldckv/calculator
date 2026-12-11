import SwiftUI

@main
struct CalculatorApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @State private var viewModel: CalculatorViewModel
    @State private var orientation = OrientationController.shared

    init() {
        let isUITesting = ProcessInfo.processInfo.arguments.contains("--uitesting")
        let store: CalculatorStore = isUITesting ? InMemoryCalculatorStore() : UserDefaultsCalculatorStore()
        _viewModel = State(initialValue: CalculatorViewModel(store: store))
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(viewModel)
                .environment(orientation)
                .environment(\.theme, Theme.current)
                .preferredColorScheme(Theme.current.colorScheme)
        }
    }
}
