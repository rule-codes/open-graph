extension OpenGraph.Locale {

    public enum Error: Swift::Error, Equatable {

        case tag(IETF.RFC.`5646`.Error)

        case form(IETF.RFC.`5646`.Tag)

        case hyphen(String)
    }
}

extension OpenGraph.Locale.Error: Swift.Hashable {}
