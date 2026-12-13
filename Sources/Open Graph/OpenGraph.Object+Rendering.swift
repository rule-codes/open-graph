extension OpenGraph.Object {

    public var pairs: [OpenGraph.Pair] {
        var pairs: [OpenGraph.Pair] = []
        func add(_ property: String, _ content: String?) {
            if let content { pairs.append(OpenGraph.Pair(property, content)) }
        }
        add("og:title", title)
        add("og:type", kind.name)
        for image in images {
            add("og:image", image.url.description)
            add("og:image:secure_url", image.secureURL?.description)
            add("og:image:type", image.type?.description)
            add("og:image:width", image.width?.description)
            add("og:image:height", image.height?.description)
            add("og:image:alt", image.alt)
        }
        add("og:url", url.description)
        add("og:description", description)
        add("og:determiner", determiner?.description)
        add("og:locale", locale?.description)
        for locale in alternateLocales { add("og:locale:alternate", locale.description) }
        add("og:site_name", siteName)
        for audio in audio {
            add("og:audio", audio.url.description)
            add("og:audio:secure_url", audio.secureURL?.description)
            add("og:audio:type", audio.type?.description)
        }
        for video in videos {
            add("og:video", video.url.description)
            add("og:video:secure_url", video.secureURL?.description)
            add("og:video:type", video.type?.description)
            add("og:video:width", video.width?.description)
            add("og:video:height", video.height?.description)
        }
        switch kind {
        case .website, .other:
            break

        case .article(let article):
            add("article:published_time", article.publishedTime?.description)
            add("article:modified_time", article.modifiedTime?.description)
            add("article:expiration_time", article.expirationTime?.description)
            for author in article.authors { add("article:author", author.description) }
            add("article:section", article.section)
            for tag in article.tags { add("article:tag", tag) }

        case .book(let book):
            for author in book.authors { add("book:author", author.description) }
            add("book:isbn", book.isbn)
            add("book:release_date", book.releaseDate?.description)
            for tag in book.tags { add("book:tag", tag) }

        case .profile(let profile):
            add("profile:first_name", profile.firstName)
            add("profile:last_name", profile.lastName)
            add("profile:username", profile.username)
            add("profile:gender", profile.gender?.description)
        }
        return pairs
    }
}
