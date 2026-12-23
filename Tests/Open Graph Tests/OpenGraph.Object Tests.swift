import Open_Graph
import Testing

enum `OpenGraph.Object Tests` {}

extension `OpenGraph.Object Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `OpenGraph.Object Tests` {
    static func uri(_ string: String) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
        try IETF.RFC.`3986`.URI(string)
    }

    static func pairs(_ list: [(String, String)]) -> [OpenGraph.Pair] {
        list.map { OpenGraph.Pair($0.0, $0.1) }
    }

    static func refusal(_ list: [(String, String)]) -> OpenGraph.Error? {
        do throws(OpenGraph.Error) {
            _ = try OpenGraph.Object(pairs: pairs(list))
            return nil
        } catch {
            return error
        }
    }

    static let basic: [(String, String)] = [
        ("og:title", "T"),
        ("og:type", "website"),
        ("og:image", "https://example.com/a.png"),
        ("og:url", "https://example.com/"),
    ]
}

extension `OpenGraph.Object Tests`.Test.Unit {

    @Test
    func `a page with an image writes the image's structured properties after it`() throws {
        let object = OpenGraph.Object(
            title: "The Rock",
            kind: .website,
            images: [
                OpenGraph.Image(
                    try `OpenGraph.Object Tests`.uri("https://example.com/rock.jpg"),
                    secureURL: try `OpenGraph.Object Tests`.uri("https://secure.example.com/rock.jpg"),
                    type: try IETF.RFC.`2045`.ContentType("image/jpeg"),
                    width: 400,
                    height: 300,
                    alt: "A shiny red apple with a bite taken out"
                ),
                OpenGraph.Image(try `OpenGraph.Object Tests`.uri("https://example.com/rock2.jpg")),
            ],
            url: try `OpenGraph.Object Tests`.uri("https://www.imdb.com/title/tt0117500/"),
            description: "Sean Connery found fame and fortune.",
            determiner: .the,
            locale: try OpenGraph.Locale("en_GB"),
            alternateLocales: [try OpenGraph.Locale("fr_FR"), try OpenGraph.Locale("es_ES")],
            siteName: "IMDb"
        )
        #expect(
            object.pairs
                == `OpenGraph.Object Tests`.pairs([
                    ("og:title", "The Rock"),
                    ("og:type", "website"),
                    ("og:image", "https://example.com/rock.jpg"),
                    ("og:image:secure_url", "https://secure.example.com/rock.jpg"),
                    ("og:image:type", "image/jpeg"),
                    ("og:image:width", "400"),
                    ("og:image:height", "300"),
                    ("og:image:alt", "A shiny red apple with a bite taken out"),
                    ("og:image", "https://example.com/rock2.jpg"),
                    ("og:url", "https://www.imdb.com/title/tt0117500/"),
                    ("og:description", "Sean Connery found fame and fortune."),
                    ("og:determiner", "the"),
                    ("og:locale", "en_GB"),
                    ("og:locale:alternate", "fr_FR"),
                    ("og:locale:alternate", "es_ES"),
                    ("og:site_name", "IMDb"),
                ])
        )
        #expect(try OpenGraph.Object(pairs: object.pairs) == object)
    }

    @Test
    func `an article writes its properties after the optional metadata`() throws {
        let article = OpenGraph.Article(
            publishedTime: try ISO.`8601`.`1`.DateTime(year: 2026, month: 11, day: 30, hour: 9, minute: 15),
            authors: [
                try `OpenGraph.Object Tests`.uri("https://example.com/people/ada"),
                try `OpenGraph.Object Tests`.uri("https://example.com/people/grace"),
            ],
            section: "Technology",
            tags: ["swift", "open graph"]
        )
        let object = OpenGraph.Object(
            title: "Typed metadata",
            kind: .article(article),
            images: [OpenGraph.Image(try `OpenGraph.Object Tests`.uri("https://example.com/cover.png"))],
            url: try `OpenGraph.Object Tests`.uri("https://example.com/typed-metadata"),
            audio: [
                OpenGraph.Audio(
                    try `OpenGraph.Object Tests`.uri("https://example.com/read-aloud.mp3"),
                    type: try IETF.RFC.`2045`.ContentType("audio/mpeg")
                )
            ]
        )
        #expect(
            object.pairs
                == `OpenGraph.Object Tests`.pairs([
                    ("og:title", "Typed metadata"),
                    ("og:type", "article"),
                    ("og:image", "https://example.com/cover.png"),
                    ("og:url", "https://example.com/typed-metadata"),
                    ("og:audio", "https://example.com/read-aloud.mp3"),
                    ("og:audio:type", "audio/mpeg"),
                    ("article:published_time", "2026-11-30T09:15:00Z"),
                    ("article:author", "https://example.com/people/ada"),
                    ("article:author", "https://example.com/people/grace"),
                    ("article:section", "Technology"),
                    ("article:tag", "swift"),
                    ("article:tag", "open graph"),
                ])
        )
        #expect(try OpenGraph.Object(pairs: object.pairs) == object)
    }

    @Test
    func `a profile and a book read back as themselves`() throws {
        let image = OpenGraph.Image(try `OpenGraph.Object Tests`.uri("https://example.com/a.png"))
        let url = try `OpenGraph.Object Tests`.uri("https://example.com/")
        let profile = OpenGraph.Object(
            title: "Ada",
            kind: .profile(OpenGraph.Profile(firstName: "Ada", lastName: "Lovelace", username: "ada", gender: .female)),
            images: [image],
            url: url
        )
        let book = OpenGraph.Object(
            title: "Notes",
            kind: .book(
                OpenGraph.Book(
                    authors: [url],
                    isbn: "978-3-16-148410-0",
                    releaseDate: try ISO.`8601`.`1`.DateTime(year: 1843, month: 9, day: 1),
                    tags: ["engines"]
                )
            ),
            images: [image],
            url: url,
            videos: [OpenGraph.Video(url, width: 640, height: 480)]
        )
        #expect(try OpenGraph.Object(pairs: profile.pairs) == profile)
        #expect(try OpenGraph.Object(pairs: book.pairs) == book)
    }

    @Test
    func `reading pairs back groups structured properties under the image before them`() throws {
        let object = try OpenGraph.Object(
            pairs: `OpenGraph.Object Tests`.pairs([
                ("article:tag", "early"),
                ("og:title", "Read"),
                ("og:image", "https://example.com/1.png"),
                ("og:image:width", "1200"),
                ("og:image:url", "https://example.com/2.png"),
                ("og:image:height", "630"),
                ("twitter:card", "summary"),
                ("og:url", "https://example.com/read"),
                ("og:type", "article"),
                ("og:determiner", ""),
                ("article:published_time", "2026-11-30T10:00:00+01:00"),
                ("profile:username", "not an article property"),
            ])
        )
        #expect(object.title == "Read")
        #expect(object.images.map(\.url.description) == ["https://example.com/1.png", "https://example.com/2.png"])
        #expect(object.images.map(\.width) == [1200, nil])
        #expect(object.images.map(\.height) == [nil, 630])
        #expect(object.determiner == .blank)
        guard case .article(let article) = object.kind else {
            Issue.record("not an article")
            return
        }
        #expect(article.tags == ["early"])
        #expect(article.publishedTime == (try ISO.`8601`.`1`.DateTime(year: 2026, month: 11, day: 30, hour: 9)))
    }
}

extension `OpenGraph.Object Tests`.Test.`Edge Case` {

    @Test
    func `each required property is refused when absent`() {
        for (index, property) in ["og:title", "og:type", "og:image", "og:url"].enumerated() {
            var list = `OpenGraph.Object Tests`.basic
            list.remove(at: index)
            #expect(`OpenGraph.Object Tests`.refusal(list) == .missing(property))
        }
    }

    @Test
    func `a second value of a single property, or of one image's property, is refused`() {
        #expect(`OpenGraph.Object Tests`.refusal(`OpenGraph.Object Tests`.basic + [("og:title", "U")]) == .duplicate("og:title"))
        #expect(
            `OpenGraph.Object Tests`.refusal(`OpenGraph.Object Tests`.basic + [("og:type", "article")])
                == .duplicate("og:type")
        )
        #expect(
            `OpenGraph.Object Tests`.refusal(
                `OpenGraph.Object Tests`.basic + [("og:image:width", "1"), ("og:image:width", "2")]
            ) == .duplicate("og:image:width")
        )
    }

    @Test
    func `a structured property before its image is refused`() {
        #expect(
            `OpenGraph.Object Tests`.refusal([("og:image:width", "1")] + `OpenGraph.Object Tests`.basic)
                == .orphan("og:image:width")
        )
        #expect(
            `OpenGraph.Object Tests`.refusal(`OpenGraph.Object Tests`.basic + [("og:video:type", "video/mp4")])
                == .orphan("og:video:type")
        )
    }

    @Test(arguments: [
        ("og:image:width", "-1"),
        ("og:image:width", "12px"),
        ("og:image:height", ""),
        ("og:locale", "e"),
        ("og:locale", "en-US"),
        ("og:determiner", "some"),
        ("og:image:type", "png"),
        ("og:url", "https://exa mple.com/"),
    ])
    func `a content without its property's form is refused`(_ property: String, _ content: String) {
        let list = `OpenGraph.Object Tests`.basic.filter { $0.0 != property } + [(property, content)]
        #expect(`OpenGraph.Object Tests`.refusal(list) == .invalid(property: property, content: content))
    }

    @Test
    func `an unmodelled type is kept by name, its properties skipped`() throws {
        var list = `OpenGraph.Object Tests`.basic
        list[1] = ("og:type", "video.movie")
        list.append(("video:duration", "100"))
        let object = try OpenGraph.Object(pairs: `OpenGraph.Object Tests`.pairs(list))
        #expect(object.kind == .other("video.movie"))
        #expect(object.pairs == `OpenGraph.Object Tests`.pairs(list.dropLast()))
    }
}
