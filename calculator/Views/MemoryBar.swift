import SwiftUI
import CalculatorCore

struct MemoryBar: View {
    var keyHeight: CGFloat = 40

    @Environment(CalculatorViewModel.self) private var viewModel
    @Environment(\.theme) private var theme

    private let keys: [Key] = [.memoryClear, .memoryRecall, .memoryAdd, .memorySubtract]

    var body: some View {
        VStack(spacing: 6) {
            HStack {
                Text("Память")
                Spacer()
                Text(viewModel.hasMemory ? "M = \(viewModel.memoryText)" : "")
                    .fontWeight(viewModel.hasMemory ? .semibold : .regular)
                    .foregroundStyle(viewModel.hasMemory ? theme.primaryText : theme.secondaryText)
                    .lineLimit(1)
                    .accessibilityIdentifier("memory.value")
            }
            .font(.caption)
            .foregroundStyle(theme.secondaryText)

            HStack(spacing: 8) {
                ForEach(keys, id: \.self) { key in
                    KeyButton(key: key, label: key.label(decimalSeparator: viewModel.decimalSeparator), fontSize: 17) {
                        viewModel.press(key)
                    }
                    .frame(height: keyHeight)
                }
            }
        }
    }
}
