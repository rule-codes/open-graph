import Open_Graph
import Testing

@Suite
struct `OpenGraph.Locale Tests` {

    @Test(arguments: [
        ("en_US", "en_US"),
        ("en_us", "en_US"),
        ("fr", "fr"),
        ("fil", "fil"),
        ("es_419", "es_419"),
    ])
    func `a locale reads as an RFC 5646 tag and writes back in the protocol's form`(
        _ text: String,
        _ written: String
    ) throws(OpenGraph.Locale.Error) {
        #expect(try OpenGraph.Locale(text).description == written)
    }

    @Test
    func `a locale holds the tag of its language and region`() throws {
        let locale = try OpenGraph.Locale("en_GB")
        #expect(locale.tag == (try IETF.RFC.`5646`.Tag("en-GB")))
        #expect(locale.tag.value == "en-GB")
        #expect(locale.tag.region != nil)
    }

    @Test
    func `a hyphen, a subtag the form cannot carry, or text that is no tag is refused`() throws {
        #expect(throws: OpenGraph.Locale.Error.hyphen("en-US")) { _ = try OpenGraph.Locale("en-US") }
        let script = try IETF.RFC.`5646`.Tag("zh-Hant-TW")
        #expect(throws: OpenGraph.Locale.Error.form(script)) { _ = try OpenGraph.Locale("zh_Hant_TW") }
        #expect(throws: OpenGraph.Locale.Error.form(script)) { _ = try OpenGraph.Locale(script) }
        do throws(OpenGraph.Locale.Error) {
            _ = try OpenGraph.Locale("e")
            Issue.record("e was read")
        } catch {
            guard case .tag = error else {
                Issue.record("expected .tag, got \(error)")
                return
            }
        }
    }

    @Test(arguments: [
        "x_whatever", "i_klingon", "zh_min_nan", "zh_yue", "zh_Hant", "de_1996", "en_a_bbb", "en_x_whatever", "en_UK",
    ])
    func `a tag the form cannot carry is refused`(_ text: String) throws {
        let tag = try IETF.RFC.`5646`.Tag(String(text.map { $0 == "_" ? "-" : $0 }))
        #expect(throws: OpenGraph.Locale.Error.form(tag)) { _ = try OpenGraph.Locale(tag) }
    }
}
