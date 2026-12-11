//
//  calculatorTests.swift
//  calculatorTests
//
//  Created by lldckv on 10.10.2026.
//

import XCTest
import CalculatorCore
@testable import calculator

@MainActor
final class calculatorViewModelTests: XCTestCase {
    private let locale = Locale(identifier: "en_US_POSIX")

    private func makeViewModel(store: InMemoryCalculatorStore = InMemoryCalculatorStore(),
                               locale: Locale? = nil) -> CalculatorViewModel {
        CalculatorViewModel(store: store, locale: locale ?? self.locale)
    }

    func testPressUpdatesDisplay() {
        let viewModel = makeViewModel()
        [Key.digit(2), .op(.add), .digit(3), .equals].forEach(viewModel.press)
        XCTAssertEqual(viewModel.display.primary, "5")
        XCTAssertEqual(viewModel.display.secondary, "2+3 =")
    }

    func testHistoryAndMemorySurviveRecreatingTheViewModel() {
        let store = InMemoryCalculatorStore()
        let first = makeViewModel(store: store)
        [Key.digit(6), .op(.multiply), .digit(7), .equals, .memoryAdd].forEach(first.press)

        // Same thing that happens on relaunch.
        let second = makeViewModel(store: store)
        XCTAssertEqual(second.history.count, 1)
        XCTAssertEqual(second.resultText(for: second.history[0]), "42")
        XCTAssertEqual(second.memoryText, "42")
    }

    func testOnlySavesWhenHistoryOrMemoryChanges() {
        let store = InMemoryCalculatorStore()
        let viewModel = makeViewModel(store: store)
        [Key.digit(1), .op(.add), .digit(1)].forEach(viewModel.press)
        XCTAssertEqual(store.saveCount, 0)
        viewModel.press(.equals)
        XCTAssertEqual(store.saveCount, 1)
    }

    func testClearHistory() {
        let store = InMemoryCalculatorStore()
        let viewModel = makeViewModel(store: store)
        [Key.digit(1), .equals].forEach(viewModel.press)
        viewModel.clearHistory()
        XCTAssertTrue(viewModel.history.isEmpty)
        XCTAssertEqual(store.snapshot?.history.count, 0)
    }

    func testUsesLocaleDecimalSeparator() {
        let viewModel = makeViewModel(locale: Locale(identifier: "de_DE"))
        XCTAssertEqual(viewModel.decimalSeparator, ",")
        [Key.digit(1), .decimalSeparator, .digit(5)].forEach(viewModel.press)
        XCTAssertEqual(viewModel.display.primary, "1,5")
    }

    func testUserDefaultsStoreRoundTrip() throws {
        let suite = "CalculatorTests.\(UUID().uuidString)"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let store = UserDefaultsCalculatorStore(defaults: defaults)
        let snapshot = CalculatorSnapshot(history: [HistoryEntry(expression: [], result: 3)], memory: 7)
        store.save(snapshot)
        XCTAssertEqual(store.load(), snapshot)
    }
}

final class ThemeTests: XCTestCase {
    func testHexParsing() {
        XCTAssertEqual(HexColor.components(from: "#FF0000"),
                       HexColor.Components(red: 1, green: 0, blue: 0, alpha: 1))
        XCTAssertEqual(HexColor.components(from: "00FF0080")?.alpha ?? 0, 128.0 / 255, accuracy: 0.0001)
        XCTAssertNil(HexColor.components(from: "#12"))
        XCTAssertNil(HexColor.components(from: "#GGGGGG"))
    }

    func testEveryKeyHasLabelAndUniqueID() {
        let keys: [Key] = (0...9).map { .digit($0) } + Operator.allCases.map { .op($0) } + [
            .decimalSeparator, .leftParen, .rightParen, .percent, .toggleSign, .equals, .clear,
            .backspace, .memoryAdd, .memorySubtract, .memoryRecall, .memoryClear,
        ]
        let ids = keys.map(\.accessibilityID)
        XCTAssertEqual(Set(ids).count, keys.count)
        XCTAssertTrue(keys.allSatisfy { !$0.label(decimalSeparator: ".").isEmpty })
    }
}
