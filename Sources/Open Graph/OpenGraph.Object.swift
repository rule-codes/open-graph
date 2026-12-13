extension OpenGraph {

    public struct Object: Sendable, Hashable {

        public var title: String

        public var kind: OpenGraph.Kind

        public var images: [OpenGraph.Image]

        public var url: IETF.RFC.`3986`.URI

        public var description: String?

        public var determiner: OpenGraph.Determiner?

        public var locale: OpenGraph.Locale?

        public var alternateLocales: [OpenGraph.Locale]

        public var siteName: String?

        public var audio: [OpenGraph.Audio]

        public var videos: [OpenGraph.Video]

        public init(
            title: String,
            kind: OpenGraph.Kind,
            images: [OpenGraph.Image],
            url: IETF.RFC.`3986`.URI,
            description: String? = nil,
            determiner: OpenGraph.Determiner? = nil,
            locale: OpenGraph.Locale? = nil,
            alternateLocales: [OpenGraph.Locale] = [],
            siteName: String? = nil,
            audio: [OpenGraph.Audio] = [],
            videos: [OpenGraph.Video] = []
        ) {
            self.title = title
            self.kind = kind
            self.images = images
            self.url = url
            self.description = description
            self.determiner = determiner
            self.locale = locale
            self.alternateLocales = alternateLocales
            self.siteName = siteName
            self.audio = audio
            self.videos = videos
        }
    }
}
