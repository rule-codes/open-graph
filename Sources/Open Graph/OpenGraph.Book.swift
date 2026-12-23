extension OpenGraph {

    public struct Book: Sendable, Hashable {

        public var authors: [IETF.RFC.`3986`.URI]

        public var isbn: String?

        public var releaseDate: ISO.`8601`.`1`.DateTime?

        public var tags: [String]

        public init(
            authors: [IETF.RFC.`3986`.URI] = [],
            isbn: String? = nil,
            releaseDate: ISO.`8601`.`1`.DateTime? = nil,
            tags: [String] = []
        ) {
            self.authors = authors
            self.isbn = isbn
            self.releaseDate = releaseDate
            self.tags = tags
        }
    }
}
