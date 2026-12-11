import Foundation
import Observation
import CalculatorCore

@MainActor
@Observable
final class CalculatorViewModel {
    private(set) var engine: CalculatorEngine
    let locale: Locale

    private let store: CalculatorStore
    @ObservationIgnored private var lastSaved: CalculatorSnapshot

    init(store: CalculatorStore, locale: Locale = .current) {
        self.store = store
        self.locale = locale
        let snapshot = store.load() ?? CalculatorSnapshot()
        self.engine = CalculatorEngine(snapshot: snapshot)
        self.lastSaved = snapshot
    }

    var display: Display { engine.display(locale: locale) }
    var history: [HistoryEntry] { engine.history }
    var hasMemory: Bool { engine.memory != nil }
    var memoryText: String {
        engine.memory.map { NumberFormatting.string(from: $0, locale: locale) } ?? ""
    }
    var decimalSeparator: String { locale.decimalSeparator ?? "." }

    func expressionText(for entry: HistoryEntry) -> String { entry.expressionText(locale: locale) }
    func resultText(for entry: HistoryEntry) -> String { entry.resultText(locale: locale) }

    func press(_ key: Key) {
        engine.press(key)
        saveIfNeeded()
    }

    func useResult(of entry: HistoryEntry) {
        engine.useResult(of: entry)
    }

    func editExpression(of entry: HistoryEntry) {
        engine.editExpression(of: entry)
    }

    func clearHistory() {
        engine.clearHistory()
        saveIfNeeded()
    }

    private func saveIfNeeded() {
        let snapshot = engine.snapshot
        guard snapshot != lastSaved else { return }
        store.save(snapshot)
        lastSaved = snapshot
    }
}
