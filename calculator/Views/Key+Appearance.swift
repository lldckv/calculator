import SwiftUI
import CalculatorCore

enum KeyStyle {
    case digit, function, operation, equals, memory
}

extension Key {
    func label(decimalSeparator: String) -> String {
        switch self {
        case .digit(let digit): return "\(digit)"
        case .decimalSeparator: return decimalSeparator
        case .op(let op): return op.symbol
        case .leftParen: return "("
        case .rightParen: return ")"
        case .percent: return "%"
        case .toggleSign: return "±"
        case .equals: return "="
        case .clear: return "C"
        case .backspace: return "⌫"
        case .memoryAdd: return "M+"
        case .memorySubtract: return "M−"
        case .memoryRecall: return "MR"
        case .memoryClear: return "MC"
        }
    }

    var systemImage: String? {
        self == .backspace ? "delete.left" : nil
    }

    var style: KeyStyle {
        switch self {
        case .digit, .decimalSeparator: return .digit
        case .op: return .operation
        case .equals: return .equals
        case .memoryAdd, .memorySubtract, .memoryRecall, .memoryClear: return .memory
        case .leftParen, .rightParen, .percent, .toggleSign, .clear, .backspace: return .function
        }
    }

    /// Stable IDs for UI test
    var accessibilityID: String {
        switch self {
        case .digit(let digit): return "key.\(digit)"
        case .decimalSeparator: return "key.decimal"
        case .op(.add): return "key.add"
        case .op(.subtract): return "key.subtract"
        case .op(.multiply): return "key.multiply"
        case .op(.divide): return "key.divide"
        case .leftParen: return "key.leftParen"
        case .rightParen: return "key.rightParen"
        case .percent: return "key.percent"
        case .toggleSign: return "key.toggleSign"
        case .equals: return "key.equals"
        case .clear: return "key.clear"
        case .backspace: return "key.backspace"
        case .memoryAdd: return "key.memoryAdd"
        case .memorySubtract: return "key.memorySubtract"
        case .memoryRecall: return "key.memoryRecall"
        case .memoryClear: return "key.memoryClear"
        }
    }

    var spokenLabel: String {
        switch self {
        case .digit(let digit): return "\(digit)"
        case .decimalSeparator: return "decimal point"
        case .op(.add): return "plus"
        case .op(.subtract): return "minus"
        case .op(.multiply): return "times"
        case .op(.divide): return "divided by"
        case .leftParen: return "open parenthesis"
        case .rightParen: return "close parenthesis"
        case .percent: return "percent"
        case .toggleSign: return "change sign"
        case .equals: return "equals"
        case .clear: return "clear"
        case .backspace: return "delete"
        case .memoryAdd: return "memory add"
        case .memorySubtract: return "memory subtract"
        case .memoryRecall: return "memory recall"
        case .memoryClear: return "memory clear"
        }
    }
}

extension Theme {
    func colors(for style: KeyStyle) -> KeyColors {
        switch style {
        case .digit: return digitKey
        case .function: return functionKey
        case .operation: return operatorKey
        case .equals: return equalsKey
        case .memory: return memoryKey
        }
    }
}
