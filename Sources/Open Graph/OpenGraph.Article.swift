import Product_Macro

extension OpenGraph {

    @Memberwise
    public struct Article: Sendable, Hashable {

        public var publishedTime: ISO.`8601`.`1`.DateTime?

        public var modifiedTime: ISO.`8601`.`1`.DateTime?

        public var expirationTime: ISO.`8601`.`1`.DateTime?

        public var authors: [IETF.RFC.`3986`.URI] = []

        public var section: String?

        public var tags: [String] = []
    }
}
