extension OpenGraph.Locale {

    public enum Error: Swift::Error, Sendable, Equatable {

        case tag(IETF.RFC.`5646`.Error)

        case form(IETF.RFC.`5646`.Tag)

        case hyphen(String)
    }
}
