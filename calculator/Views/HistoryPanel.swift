import SwiftUI
import UIKit
import CalculatorCore

struct HistoryPanel: View {
    @Environment(CalculatorViewModel.self) private var viewModel
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(spacing: 10) {
            header
            list
            MemoryBar()
        }
        .padding(12)
        .background(theme.panel, in: RoundedRectangle(cornerRadius: theme.cornerRadius + 4, style: .continuous))
    }

    private var header: some View {
        HStack {
            Label("История", systemImage: "clock.arrow.circlepath")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(theme.secondaryText)
            Spacer()
            if !viewModel.history.isEmpty {
                Button("Очистить") {
                    withAnimation { viewModel.clearHistory() }
                }
                .font(.subheadline)
                .foregroundStyle(theme.operatorKey.background)
                .accessibilityIdentifier("history.clear")
            }
        }
    }

    @ViewBuilder
    private var list: some View {
        if viewModel.history.isEmpty {
            Text("Нет истории")
                .font(.footnote)
                .foregroundStyle(theme.secondaryText)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            ScrollView {
                LazyVStack(spacing: 6) {
                    ForEach(Array(viewModel.history.enumerated()), id: \.element.id) { index, entry in
                        HistoryRow(entry: entry)
                            .accessibilityIdentifier("history.row.\(index)")
                    }
                }
            }
            .scrollIndicators(.hidden)
            .frame(maxHeight: .infinity)
        }
    }
}

private struct HistoryRow: View {
    let entry: HistoryEntry

    @Environment(CalculatorViewModel.self) private var viewModel
    @Environment(\.theme) private var theme

    var body: some View {
        Button {
            viewModel.useResult(of: entry)
        } label: {
            VStack(alignment: .trailing, spacing: 2) {
                Text(viewModel.expressionText(for: entry))
                    .font(.footnote)
                    .foregroundStyle(theme.secondaryText)
                    .lineLimit(1)
                    .truncationMode(.head)
                Text("= " + viewModel.resultText(for: entry))
                    .font(.system(.body, design: theme.fontDesign).weight(.semibold))
                    .foregroundStyle(theme.primaryText)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(.vertical, 6)
            .padding(.horizontal, 10)
            .background(theme.digitKey.background.opacity(0.5),
                        in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        }
        .buttonStyle(.plain)
        .contextMenu {
            Button("Использовать результат", systemImage: "arrow.down.to.line") { viewModel.useResult(of: entry) }
            Button("Редактировать", systemImage: "pencil") { viewModel.editExpression(of: entry) }
            Button("Скопировать", systemImage: "doc.on.doc") {
                UIPasteboard.general.string = viewModel.resultText(for: entry)
            }
        }
    }
}
