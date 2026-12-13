extension OpenGraph {

    public enum Kind: Sendable, Hashable {

        case website

        case article(OpenGraph.Article)

        case book(OpenGraph.Book)

        case profile(OpenGraph.Profile)

        case other(String)
    }
}

extension OpenGraph.Kind {

    public var name: String {
        switch self {
        case .website: "website"
        case .article: "article"
        case .book: "book"
        case .profile: "profile"
        case .other(let name): name
        }
    }
}
