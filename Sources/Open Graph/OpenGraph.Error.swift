extension OpenGraph {

    public enum Error: Swift::Error, Sendable, Hashable {

        case missing(String)

        case duplicate(String)

        case orphan(String)

        case invalid(property: String, content: String)
    }
}
