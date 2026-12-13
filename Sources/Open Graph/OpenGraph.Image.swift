extension OpenGraph {

    public struct Image: Sendable, Hashable {

        public var url: IETF.RFC.`3986`.URI

        public var secureURL: IETF.RFC.`3986`.URI?

        public var type: IETF.RFC.`2045`.ContentType?

        public var width: Cardinal?

        public var height: Cardinal?

        public var alt: String?

        public init(
            _ url: IETF.RFC.`3986`.URI,
            secureURL: IETF.RFC.`3986`.URI? = nil,
            type: IETF.RFC.`2045`.ContentType? = nil,
            width: Cardinal? = nil,
            height: Cardinal? = nil,
            alt: String? = nil
        ) {
            self.url = url
            self.secureURL = secureURL
            self.type = type
            self.width = width
            self.height = height
            self.alt = alt
        }
    }
}
