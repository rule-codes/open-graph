#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Open_Graph
    import Testing

    extension Allocations {
        @Test
        func `Media from an address`() throws {
            let url = try IETF.RFC.`3986`.URI("https://example.com/a.png")
            Self.record("OpenGraph.Audio.init(_:secureURL:type:)", expected: 0) {
                Benchmark.consume(OpenGraph.Audio(url))
            }
            Self.record("OpenGraph.Image.init(_:secureURL:type:width:height:alt:)", expected: 0) {
                Benchmark.consume(OpenGraph.Image(url, width: 400, height: 300))
            }
            Self.record("OpenGraph.Video.init(_:secureURL:type:width:height:)", expected: 0) {
                Benchmark.consume(OpenGraph.Video(url, width: 400, height: 300))
            }
        }

        @Test
        func `A locale from a tag and from text`() throws {
            let tag = try IETF.RFC.`5646`.Tag("en-GB")
            let locale = try OpenGraph.Locale(tag)
            Self.record("OpenGraph.Locale.init(_: IETF.RFC.`5646`.Tag)", expected: 0) {
                do throws(OpenGraph.Locale.Error) { Benchmark.consume(try OpenGraph.Locale(tag)) } catch {}
            }
            let parse = Self.calls("IETF.RFC.5646.Tag.init(_:)") {
                do throws(IETF.RFC.`5646`.Error) { Benchmark.consume(try IETF.RFC.`5646`.Tag("en-GB")) } catch {}
            }
            Self.record("OpenGraph.Locale.init(_: some StringProtocol)", expected: parse) {
                do throws(OpenGraph.Locale.Error) { Benchmark.consume(try OpenGraph.Locale("en_GB")) } catch {}
            }
            Self.record("OpenGraph.Locale.description", expected: 1) {
                Benchmark.consume(locale.description)
            }
        }

        @Test
        func `A determiner and a gender from text`() {
            Self.record("OpenGraph.Determiner.init(_:)", expected: 0) {
                Benchmark.consume(OpenGraph.Determiner("the"))
            }
            Self.record("OpenGraph.Profile.Gender.init(_:)", expected: 0) {
                Benchmark.consume(OpenGraph.Profile.Gender("female"))
            }
        }

        @Test
        func `An object from its parts, to pairs and back`() throws {
            let url = try IETF.RFC.`3986`.URI("https://example.com/")
            let images = [OpenGraph.Image(try IETF.RFC.`3986`.URI("https://example.com/a.png"))]
            let object = OpenGraph.Object(title: "T", kind: .website, images: images, url: url)
            let pairs = object.pairs
            Self.record("OpenGraph.Object.init(title:kind:images:url:description:determiner:locale:alternateLocales:siteName:audio:videos:)", expected: 0) {
                Benchmark.consume(OpenGraph.Object(title: "T", kind: .website, images: images, url: url))
            }
            Self.record("OpenGraph.Object.pairs", expected: 3) {
                Benchmark.consume(object.pairs)
            }
            Self.record("OpenGraph.Object.init(pairs:)", expected: 37) {
                do throws(OpenGraph.Error) { Benchmark.consume(try OpenGraph.Object(pairs: pairs)) } catch {}
            }
        }
    }
#endif
