extension OpenGraph {

    public enum Error: Swift::Error, Hashable {

        case missing(String)

        case duplicate(String)

        case orphan(String)

        case invalid(property: String, content: String)
    }
}
