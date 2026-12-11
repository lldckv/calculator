import Foundation
import CalculatorCore

protocol CalculatorStore: AnyObject {
    func load() -> CalculatorSnapshot?
    func save(_ snapshot: CalculatorSnapshot)
}

final class UserDefaultsCalculatorStore: CalculatorStore {
    private let defaults: UserDefaults
    private let key: String

    init(defaults: UserDefaults = .standard, key: String = "calculator.snapshot.v1") {
        self.defaults = defaults
        self.key = key
    }

    func load() -> CalculatorSnapshot? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(CalculatorSnapshot.self, from: data)
    }

    func save(_ snapshot: CalculatorSnapshot) {
        guard let data = try? JSONEncoder().encode(snapshot) else { return }
        defaults.set(data, forKey: key)
    }
}

final class InMemoryCalculatorStore: CalculatorStore {
    private(set) var snapshot: CalculatorSnapshot?
    private(set) var saveCount = 0

    init(snapshot: CalculatorSnapshot? = nil) {
        self.snapshot = snapshot
    }

    func load() -> CalculatorSnapshot? { snapshot }

    func save(_ snapshot: CalculatorSnapshot) {
        self.snapshot = snapshot
        saveCount += 1
    }
}
