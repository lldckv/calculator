import SwiftUI
import CalculatorCore

struct KeypadView: View {
    var spacing: CGFloat = 10
    var fontSize: CGFloat = 28

    @Environment(CalculatorViewModel.self) private var viewModel

    private struct Slot: Identifiable {
        let key: Key
        var span = 1
        var id: Key { key }
        init(_ key: Key, span: Int = 1) { self.key = key; self.span = span }
    }

    private let rows: [[Slot]] = [
        [Slot(.clear), Slot(.backspace), Slot(.percent), Slot(.op(.divide))],
        [Slot(.leftParen), Slot(.rightParen), Slot(.toggleSign), Slot(.op(.multiply))],
        [Slot(.digit(7)), Slot(.digit(8)), Slot(.digit(9)), Slot(.op(.subtract))],
        [Slot(.digit(4)), Slot(.digit(5)), Slot(.digit(6)), Slot(.op(.add))],
        [Slot(.digit(1)), Slot(.digit(2)), Slot(.digit(3)), Slot(.decimalSeparator)],
        [Slot(.digit(0), span: 2), Slot(.equals, span: 2)],
    ]

    var body: some View {
        Grid(horizontalSpacing: spacing, verticalSpacing: spacing) {
            ForEach(rows.indices, id: \.self) { rowIndex in
                GridRow {
                    ForEach(rows[rowIndex]) { slot in
                        KeyButton(key: slot.key,
                                  label: slot.key.label(decimalSeparator: viewModel.decimalSeparator),
                                  fontSize: fontSize) {
                            viewModel.press(slot.key)
                        }
                        .gridCellColumns(slot.span)
                    }
                }
            }
        }
    }
}
