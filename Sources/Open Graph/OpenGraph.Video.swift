extension OpenGraph {

    public struct Video: Sendable, Hashable {

        public var url: IETF.RFC.`3986`.URI

        public var secureURL: IETF.RFC.`3986`.URI?

        public var type: IETF.RFC.`2045`.ContentType?

        public var width: Cardinal?

        public var height: Cardinal?

        public init(
            _ url: IETF.RFC.`3986`.URI,
            secureURL: IETF.RFC.`3986`.URI? = nil,
            type: IETF.RFC.`2045`.ContentType? = nil,
            width: Cardinal? = nil,
            height: Cardinal? = nil
        ) {
            self.url = url
            self.secureURL = secureURL
            self.type = type
            self.width = width
            self.height = height
        }
    }
}
