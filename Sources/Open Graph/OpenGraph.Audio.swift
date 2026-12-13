extension OpenGraph {

    public struct Audio: Sendable, Hashable {

        public var url: IETF.RFC.`3986`.URI

        public var secureURL: IETF.RFC.`3986`.URI?

        public var type: IETF.RFC.`2045`.ContentType?

        public init(
            _ url: IETF.RFC.`3986`.URI,
            secureURL: IETF.RFC.`3986`.URI? = nil,
            type: IETF.RFC.`2045`.ContentType? = nil
        ) {
            self.url = url
            self.secureURL = secureURL
            self.type = type
        }
    }
}
