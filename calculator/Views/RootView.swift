import SwiftUI
struct RootView: View {
    var body: some View {
        GeometryReader { geometry in
            let size = geometry.size
            Group {
                if size.width > size.height {
                    landscape(size)
                } else {
                    portrait(size)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }
        .background(ThemedBackground())
    }

    private func portrait(_ size: CGSize) -> some View {
        VStack(spacing: 12) {
            TopBar()
            HistoryPanel()
                .frame(maxHeight: .infinity)
            DisplayView(primarySize: 60)
            KeypadView(spacing: 10, fontSize: 28)
                .frame(height: size.height * 0.46)
        }
    }

    private func landscape(_ size: CGSize) -> some View {
        HStack(spacing: 16) {
            VStack(spacing: 10) {
                TopBar()
                HistoryPanel()
            }
            .frame(width: size.width * 0.36)

            VStack(spacing: 6) {
                DisplayView(primarySize: 40)
                KeypadView(spacing: 6, fontSize: 20)
            }
        }
    }
}

/// Palette background
struct ThemedBackground: View {
    @Environment(\.theme) private var theme

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                theme.background
                if let name = theme.backgroundImage {
                    Image(name)
                        .resizable()
                        .scaledToFill()
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .clipped()
                        .opacity(theme.backgroundImageOpacity)
                }
            }
        }
        .ignoresSafeArea()
    }
}

#Preview("Portrait") {
    RootView()
        .environment(CalculatorViewModel(store: InMemoryCalculatorStore()))
        .environment(OrientationController.shared)
}

#Preview("Landscape", traits: .landscapeLeft) {
    RootView()
        .environment(CalculatorViewModel(store: InMemoryCalculatorStore()))
        .environment(OrientationController.shared)
}
