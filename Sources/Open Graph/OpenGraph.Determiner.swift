extension OpenGraph {

    public enum Determiner: Sendable, Hashable, CaseIterable {

        case a

        case an

        case the

        case blank

        case auto
    }
}

extension OpenGraph.Determiner: CustomStringConvertible {

    public var description: String {
        switch self {
        case .a: "a"
        case .an: "an"
        case .the: "the"
        case .blank: ""
        case .auto: "auto"
        }
    }
}

extension OpenGraph.Determiner {

    public init?(_ content: some StringProtocol) {
        guard let value = Self.allCases.first(where: { $0.description == content }) else { return nil }
        self = value
    }
}
