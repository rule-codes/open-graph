#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ogp_Open_Graph
    import Testing

    extension Allocations {
        @Test
        func `Media from an address`() throws {
            let url = try IETF.RFC.`3986`.URI("https://example.com/a.png")
            Self.record("Ogp.OpenGraph.Audio.init(_:secureURL:type:)", expected: 0) {
                Benchmark.consume(Ogp.OpenGraph.Audio(url))
            }
            Self.record("Ogp.OpenGraph.Image.init(_:secureURL:type:width:height:alt:)", expected: 0) {
                Benchmark.consume(Ogp.OpenGraph.Image(url, width: 400, height: 300))
            }
            Self.record("Ogp.OpenGraph.Video.init(_:secureURL:type:width:height:)", expected: 0) {
                Benchmark.consume(Ogp.OpenGraph.Video(url, width: 400, height: 300))
            }
        }

        @Test
        func `A locale from a tag and from text`() throws {
            let tag = try IETF.RFC.`5646`.Tag("en-GB")
            let locale = try Ogp.OpenGraph.Locale(tag)
            Self.record("Ogp.OpenGraph.Locale.init(_:)", expected: 0) {
                do throws(Ogp.OpenGraph.Locale.Error) { Benchmark.consume(try Ogp.OpenGraph.Locale(tag)) } catch {}
            }
            Self.record("Ogp.OpenGraph.Locale.init(_:)", expected: 4) {
                do throws(Ogp.OpenGraph.Locale.Error) { Benchmark.consume(try Ogp.OpenGraph.Locale("en_GB")) } catch {}
            }
            Self.record("Ogp.OpenGraph.Locale.description", expected: 1) {
                Benchmark.consume(locale.description)
            }
        }

        @Test
        func `A determiner and a gender from text`() {
            Self.record("Ogp.OpenGraph.Determiner.init(_:)", expected: 0) {
                Benchmark.consume(Ogp.OpenGraph.Determiner("the"))
            }
            Self.record("Ogp.OpenGraph.Profile.Gender.init(_:)", expected: 0) {
                Benchmark.consume(Ogp.OpenGraph.Profile.Gender("female"))
            }
        }

        @Test
        func `An object from its parts, to pairs and back`() throws {
            let url = try IETF.RFC.`3986`.URI("https://example.com/")
            let images = [Ogp.OpenGraph.Image(try IETF.RFC.`3986`.URI("https://example.com/a.png"))]
            let object = Ogp.OpenGraph.Object(title: "T", kind: .website, images: images, url: url)
            let pairs = object.pairs
            Self.record("Ogp.OpenGraph.Object.init(title:kind:images:url:description:determiner:locale:alternateLocales:siteName:audio:videos:)", expected: 0) {
                Benchmark.consume(Ogp.OpenGraph.Object(title: "T", kind: .website, images: images, url: url))
            }
            Self.record("Ogp.OpenGraph.Object.pairs", expected: 3) {
                Benchmark.consume(object.pairs)
            }
            Self.record("Ogp.OpenGraph.Object.init(pairs:)", expected: 37) {
                do throws(Ogp.OpenGraph.Error) { Benchmark.consume(try Ogp.OpenGraph.Object(pairs: pairs)) } catch {}
            }
        }
    }
#endif
