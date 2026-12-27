extension OpenGraph.Object {

    public init(pairs: some Swift.Sequence<OpenGraph.Pair>) throws(OpenGraph.Error) {
        let pairs = Array(pairs)
        var reader = Reader()
        for pair in pairs where pair.property == "og:type" {
            try reader.once(pair)
            reader.kind = pair.content
        }
        for pair in pairs {
            try reader.read(pair)
        }
        self = try reader.object()
    }
}

extension OpenGraph.Object {

    fileprivate struct Reader {
        var seen: Set<String> = []
        var kind: String?
        var title: String?
        var url: IETF.RFC.`3986`.URI?
        var description: String?
        var determiner: OpenGraph.Determiner?
        var locale: OpenGraph.Locale?
        var alternateLocales: [OpenGraph.Locale] = []
        var siteName: String?
        var images: [OpenGraph.Image] = []
        var audio: [OpenGraph.Audio] = []
        var videos: [OpenGraph.Video] = []
        var article = OpenGraph.Article()
        var book = OpenGraph.Book()
        var profile = OpenGraph.Profile()
    }
}

extension OpenGraph.Object.Reader {

    mutating func once(_ pair: OpenGraph.Pair) throws(OpenGraph.Error) {
        guard seen.insert(pair.property).inserted else { throw .duplicate(pair.property) }
    }

    static func set<Value>(_ slot: inout Value?, _ value: Value, _ pair: OpenGraph.Pair) throws(OpenGraph.Error) {
        guard slot == nil else { throw .duplicate(pair.property) }
        slot = value
    }

    static func last<Item>(
        _ items: inout [Item],
        _ pair: OpenGraph.Pair,
        _ change: (inout Item) throws(OpenGraph.Error) -> Void
    ) throws(OpenGraph.Error) {
        guard var item = items.popLast() else { throw .orphan(pair.property) }
        try change(&item)
        items.append(item)
    }

    mutating func read(_ pair: OpenGraph.Pair) throws(OpenGraph.Error) {
        let p = pair
        switch p.property {
        case "og:type":
            break

        case "og:title":
            try once(p)
            title = p.content

        case "og:url":
            try once(p)
            url = try Self.uri(p)

        case "og:description":
            try once(p)
            description = p.content

        case "og:determiner":
            try once(p)
            guard let value = OpenGraph.Determiner(p.content) else { throw Self.invalid(p) }
            determiner = value

        case "og:locale":
            try once(p)
            locale = try Self.locale(p)

        case "og:locale:alternate":
            alternateLocales.append(try Self.locale(p))

        case "og:site_name":
            try once(p)
            siteName = p.content

        case "og:image", "og:image:url":
            images.append(OpenGraph.Image(try Self.uri(p)))

        case "og:image:secure_url":
            try Self.last(&images, p) { item throws(OpenGraph.Error) in try Self.set(&item.secureURL, try Self.uri(p), p) }

        case "og:image:type":
            try Self.last(&images, p) { item throws(OpenGraph.Error) in try Self.set(&item.type, try Self.contentType(p), p) }

        case "og:image:width":
            try Self.last(&images, p) { item throws(OpenGraph.Error) in try Self.set(&item.width, try Self.cardinal(p), p) }

        case "og:image:height":
            try Self.last(&images, p) { item throws(OpenGraph.Error) in try Self.set(&item.height, try Self.cardinal(p), p) }

        case "og:image:alt":
            try Self.last(&images, p) { item throws(OpenGraph.Error) in try Self.set(&item.alt, p.content, p) }

        case "og:audio", "og:audio:url":
            audio.append(OpenGraph.Audio(try Self.uri(p)))

        case "og:audio:secure_url":
            try Self.last(&audio, p) { item throws(OpenGraph.Error) in try Self.set(&item.secureURL, try Self.uri(p), p) }

        case "og:audio:type":
            try Self.last(&audio, p) { item throws(OpenGraph.Error) in try Self.set(&item.type, try Self.contentType(p), p) }

        case "og:video", "og:video:url":
            videos.append(OpenGraph.Video(try Self.uri(p)))

        case "og:video:secure_url":
            try Self.last(&videos, p) { item throws(OpenGraph.Error) in try Self.set(&item.secureURL, try Self.uri(p), p) }

        case "og:video:type":
            try Self.last(&videos, p) { item throws(OpenGraph.Error) in try Self.set(&item.type, try Self.contentType(p), p) }

        case "og:video:width":
            try Self.last(&videos, p) { item throws(OpenGraph.Error) in try Self.set(&item.width, try Self.cardinal(p), p) }

        case "og:video:height":
            try Self.last(&videos, p) { item throws(OpenGraph.Error) in try Self.set(&item.height, try Self.cardinal(p), p) }

        default:
            try readKind(p)
        }
    }

    mutating func readKind(_ p: OpenGraph.Pair) throws(OpenGraph.Error) {
        switch (kind, p.property) {
        case ("article", "article:published_time"):
            try Self.set(&article.publishedTime, try Self.dateTime(p), p)

        case ("article", "article:modified_time"):
            try Self.set(&article.modifiedTime, try Self.dateTime(p), p)

        case ("article", "article:expiration_time"):
            try Self.set(&article.expirationTime, try Self.dateTime(p), p)

        case ("article", "article:author"):
            article.authors.append(try Self.uri(p))

        case ("article", "article:section"):
            try Self.set(&article.section, p.content, p)

        case ("article", "article:tag"):
            article.tags.append(p.content)

        case ("book", "book:author"):
            book.authors.append(try Self.uri(p))

        case ("book", "book:isbn"):
            try Self.set(&book.isbn, p.content, p)

        case ("book", "book:release_date"):
            try Self.set(&book.releaseDate, try Self.dateTime(p), p)

        case ("book", "book:tag"):
            book.tags.append(p.content)

        case ("profile", "profile:first_name"):
            try Self.set(&profile.firstName, p.content, p)

        case ("profile", "profile:last_name"):
            try Self.set(&profile.lastName, p.content, p)

        case ("profile", "profile:username"):
            try Self.set(&profile.username, p.content, p)

        case ("profile", "profile:gender"):
            guard let gender = OpenGraph.Profile.Gender(p.content) else { throw Self.invalid(p) }
            try Self.set(&profile.gender, gender, p)

        default:
            break
        }
    }

    func object() throws(OpenGraph.Error) -> OpenGraph.Object {
        guard let title else { throw .missing("og:title") }
        guard let kind else { throw .missing("og:type") }
        guard !images.isEmpty else { throw .missing("og:image") }
        guard let url else { throw .missing("og:url") }
        let resolved: OpenGraph.Kind =
            switch kind {
            case "website": .website
            case "article": .article(article)
            case "book": .book(book)
            case "profile": .profile(profile)
            default: .other(kind)
            }
        return OpenGraph.Object(
            title: title,
            kind: resolved,
            images: images,
            url: url,
            description: description,
            determiner: determiner,
            locale: locale,
            alternateLocales: alternateLocales,
            siteName: siteName,
            audio: audio,
            videos: videos
        )
    }
}

extension OpenGraph.Object.Reader {

    static func invalid(_ p: OpenGraph.Pair) -> OpenGraph.Error {
        .invalid(property: p.property, content: p.content)
    }

    static func uri(_ p: OpenGraph.Pair) throws(OpenGraph.Error) -> IETF.RFC.`3986`.URI {
        do throws(IETF.RFC.`3986`.Error) {
            return try IETF.RFC.`3986`.URI(p.content)
        } catch {
            throw invalid(p)
        }
    }

    static func contentType(_ p: OpenGraph.Pair) throws(OpenGraph.Error) -> IETF.RFC.`2045`.ContentType {
        do throws(IETF.RFC.`2045`.ContentType.Error) {
            return try IETF.RFC.`2045`.ContentType(p.content)
        } catch {
            throw invalid(p)
        }
    }

    static func dateTime(_ p: OpenGraph.Pair) throws(OpenGraph.Error) -> ISO.`8601`.`1`.DateTime {
        do throws(ISO.`8601`.`1`.DateTime.Parser.Error) {
            return try ISO.`8601`.`1`.DateTime(p.content)
        } catch {
            throw invalid(p)
        }
    }

    static func locale(_ p: OpenGraph.Pair) throws(OpenGraph.Error) -> OpenGraph.Locale {
        do throws(OpenGraph.Locale.Error) {
            return try OpenGraph.Locale(p.content)
        } catch {
            throw invalid(p)
        }
    }

    static func cardinal(_ p: OpenGraph.Pair) throws(OpenGraph.Error) -> Cardinal {
        guard let value = Cardinal(p.content) else { throw invalid(p) }
        return value
    }
}
