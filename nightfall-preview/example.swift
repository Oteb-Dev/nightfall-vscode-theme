import Foundation

// Protocols with associated types, property wrappers, actors and result builders.
@propertyWrapper
struct NonEmpty<Value: Collection> {
    private var value: Value

    init(wrappedValue: Value) {
        precondition(!wrappedValue.isEmpty, "A coleção não pode estar vazia")
        value = wrappedValue
    }

    var wrappedValue: Value {
        get { value }

        set {
            precondition(!newValue.isEmpty)
            value = newValue
        }
    }
}

protocol Describable {
    associatedtype Output: StringProtocol

    func describe() -> Output
}

enum TokenValue: Equatable {
    case color(red: UInt8, green: UInt8, blue: UInt8)
    case dimension(Double, unit: Unit)
    case keyword(String)

    enum Unit: String {
        case pixel = "px"
        case rem
        case percent = "%"
    }
}

struct ThemeToken: Describable {
    let name: String
    let value: TokenValue

    @NonEmpty var tags: [String] = ["preview"]

    func describe() -> String {
        switch value {
            case let .color(red, green, blue):
                return "\(name): rgb(\(red), \(green), \(blue))"
            case let .dimension(amount, unit) where amount.isFinite:
                return "\(name): \(amount)\(unit.rawValue)"
            case .dimension:
                return "\(name): invalid dimension"
            case let .keyword(keyword):
                return "\(name): \(keyword)"
        }
    }
}

extension Collection where Element == ThemeToken {
    subscript(token name: String) -> ThemeToken? {
        first { $0.name == name }
    }
}

actor TokenRepository {
    private var tokens: [ThemeToken] = []

    func insert(_ token: ThemeToken) async throws {
        guard !tokens.contains(where: { $0.name == token.name }) else {
            throw CocoaError(.fileWriteFileExists)
        }

        tokens.append(token)
    }

    func snapshot() -> [ThemeToken] {
        tokens.sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }
}

let samples: [ThemeToken] = [
    .init(name: "accent", value: .color(red: 125, green: 211, blue: 252)),
    .init(name: "radius", value: .dimension(0.75, unit: .rem)),
    .init(name: "font-weight", value: .keyword("semibold")),
]

Task {
    let repository = TokenRepository()

    for token in samples {
        try await repository.insert(token)
    }

    for token in await repository.snapshot() {
        print(token.describe())
    }
}
