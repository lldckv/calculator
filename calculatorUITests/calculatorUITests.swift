//
//  calculatorUITests.swift
//  calculatorUITests
//
//  Created by lldckv on 10.10.2026.
//

import XCTest

final class calculatorUITests: XCTestCase {
    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        XCUIDevice.shared.orientation = .portrait
        app = XCUIApplication()
        app.launchArguments = ["--uitesting"]
        app.launch()
    }

    override func tearDownWithError() throws {
        XCUIDevice.shared.orientation = .portrait
    }

    private func tap(_ ids: String...) {
        for id in ids { app.buttons[id].tap() }
    }

    private var primary: String { app.staticTexts["display.primary"].label }

    func testAddition() {
        tap("key.1", "key.2", "key.add", "key.3", "key.equals")
        XCTAssertEqual(primary, "15")
    }

    func testPrecedenceAndParentheses() {
        tap("key.leftParen", "key.2", "key.add", "key.3", "key.rightParen", "key.multiply", "key.4", "key.equals")
        XCTAssertEqual(primary, "20")
    }

    func testDivisionByZeroShowsError() {
        tap("key.5", "key.divide", "key.0", "key.equals")
        XCTAssertEqual(primary, "Cannot divide by zero")
    }

    func testMissingParenthesisShowsError() {
        tap("key.leftParen", "key.2", "key.equals")
        XCTAssertEqual(primary, "Missing )")
    }

    func testClearAndBackspace() {
        tap("key.1", "key.2", "key.3", "key.backspace")
        XCTAssertEqual(primary, "12")
        tap("key.clear")
        XCTAssertEqual(primary, "0")
    }

    func testMemoryKeys() {
        tap("key.8", "key.memoryAdd", "key.clear", "key.memoryRecall")
        XCTAssertEqual(primary, "8")
        XCTAssertEqual(app.staticTexts["memory.value"].label, "M = 8")
        tap("key.memoryClear")
        XCTAssertEqual(app.staticTexts["memory.value"].label, "empty")
    }

    func testHistorySurvivesRotation() {
        tap("key.2", "key.add", "key.2", "key.equals")
        let row = app.buttons["history.row.0"]
        XCTAssertTrue(row.waitForExistence(timeout: 2))

        XCUIDevice.shared.orientation = .landscapeLeft
        XCTAssertTrue(row.waitForExistence(timeout: 2))
        XCTAssertEqual(primary, "4")

        XCUIDevice.shared.orientation = .portrait
        XCTAssertTrue(row.waitForExistence(timeout: 2))
    }

    func testRotateButtonSwitchesToLandscapeAndBack() {
        let window = app.windows.firstMatch
        XCTAssertLessThan(window.frame.width, window.frame.height)

        app.buttons["button.rotate"].tap()
        let landscape = NSPredicate { _, _ in window.frame.width > window.frame.height }
        wait(for: [expectation(for: landscape, evaluatedWith: nil)], timeout: 3)

        app.buttons["button.rotate"].tap()
        let portrait = NSPredicate { _, _ in window.frame.width < window.frame.height }
        wait(for: [expectation(for: portrait, evaluatedWith: nil)], timeout: 3)
    }
}
