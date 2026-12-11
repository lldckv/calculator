import SwiftUI
import UIKit
import CalculatorCore


struct DisplayView: View {
    var primarySize: CGFloat = 64

    @Environment(CalculatorViewModel.self) private var viewModel
    @Environment(\.theme) private var theme

    var body: some View {
        let display = viewModel.display

        VStack(alignment: .trailing, spacing: 4) {
            Text(display.secondary.isEmpty ? " " : display.secondary)
                .font(.system(size: primarySize * 0.36, design: theme.fontDesign))
                .foregroundStyle(theme.secondaryText)
                .lineLimit(1)
                .truncationMode(.head)
                .minimumScaleFactor(0.6)
                .accessibilityIdentifier("display.secondary")

            GeometryReader { geo in
                ScrollViewReader { proxy in
                    ScrollView(.horizontal, showsIndicators: false) {
                        Text(display.primary)
                            .font(.system(size: fittedSize(for: display.primary), weight: .light, design: theme.fontDesign))
                            .foregroundStyle(display.isError ? theme.errorText : theme.primaryText)
                            .lineLimit(1)
                            .fixedSize()
                            .frame(minWidth: geo.size.width, alignment: .trailing)   // short numbers stay on the right
                            .id("primary")
                            .accessibilityIdentifier("display.primary")
                    }
                    .onChange(of: display.primary) {
                        proxy.scrollTo("primary", anchor: .trailing)                 //show the latest digit
                    }
                }
            }
            .frame(height: primarySize * 1.25)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        .padding(.horizontal, 8)
        .contextMenu {
            Button("Скопировать", systemImage: "doc.on.doc") {
                UIPasteboard.general.string = display.primary
            }
        }
    }
    private func fittedSize(for text: String) -> CGFloat {
        let scale = min(1, max(0.55, 9 / Double(max(text.count, 1))))
        return primarySize * scale
    }
}
