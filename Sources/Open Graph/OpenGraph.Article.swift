extension OpenGraph {

    public struct Article: Sendable, Hashable {

        public var publishedTime: ISO.`8601`.`1`.DateTime?

        public var modifiedTime: ISO.`8601`.`1`.DateTime?

        public var expirationTime: ISO.`8601`.`1`.DateTime?

        public var authors: [IETF.RFC.`3986`.URI]

        public var section: String?

        public var tags: [String]

        public init(
            publishedTime: ISO.`8601`.`1`.DateTime? = nil,
            modifiedTime: ISO.`8601`.`1`.DateTime? = nil,
            expirationTime: ISO.`8601`.`1`.DateTime? = nil,
            authors: [IETF.RFC.`3986`.URI] = [],
            section: String? = nil,
            tags: [String] = []
        ) {
            self.publishedTime = publishedTime
            self.modifiedTime = modifiedTime
            self.expirationTime = expirationTime
            self.authors = authors
            self.section = section
            self.tags = tags
        }
    }
}
