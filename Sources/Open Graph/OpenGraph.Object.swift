import Product_Macro

extension OpenGraph {

    @Memberwise
    public struct Object: Sendable, Hashable {

        public var title: String

        public var kind: OpenGraph.Kind

        public var images: [OpenGraph.Image]

        public var url: IETF.RFC.`3986`.URI

        public var description: String?

        public var determiner: OpenGraph.Determiner?

        public var locale: OpenGraph.Locale?

        public var alternateLocales: [OpenGraph.Locale] = []

        public var siteName: String?

        public var audio: [OpenGraph.Audio] = []

        public var videos: [OpenGraph.Video] = []
    }
}
