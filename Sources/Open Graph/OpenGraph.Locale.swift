extension OpenGraph {

    public struct Locale: Sendable, Hashable {

        public let tag: IETF.RFC.`5646`.Tag

        public init(_ tag: IETF.RFC.`5646`.Tag) throws(OpenGraph.Locale.Error) {
            guard tag.language != nil, tag.extendedLanguages.isEmpty, tag.script == nil, tag.variants.isEmpty, tag.extensions.isEmpty,
                tag.privateUse.isEmpty, tag.unlisted.isEmpty
            else { throw .form(tag) }
            self.tag = tag
        }

        public init(_ text: some StringProtocol) throws(OpenGraph.Locale.Error) {
            guard !text.utf8.contains(0x2D) else { throw .hyphen(String(text)) }
            let hyphenated = String(unsafeUninitializedCapacity: text.utf8.count) { buffer in
                unsafe buffer.initialize(from: text.utf8.lazy.map { $0 == 0x5F ? 0x2D : $0 }).index
            }
            let tag: IETF.RFC.`5646`.Tag
            do throws(IETF.RFC.`5646`.Error) {
                tag = try IETF.RFC.`5646`.Tag(hyphenated)
            } catch {
                throw .tag(error)
            }
            try self.init(tag)
        }
    }
}

extension OpenGraph.Locale: CustomStringConvertible {

    public var description: String {
        String(decoding: tag.value.utf8.lazy.map { $0 == 0x2D ? 0x5F : $0 }, as: UTF8.self)
    }
}
