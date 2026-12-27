# open-graph

Use this package when a page must carry Open Graph metadata, the protocol published at ogp.me, or when you read that metadata from a page, and import the Open Graph product, whose types live under OpenGraph.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/open-graph", branch: "main")`
- `.product(name: "Open Graph", package: "open-graph")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Open Graph` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Open_Graph

- `OpenGraph` (enum)
- `OpenGraph.Article` (struct)
- `OpenGraph.Audio` (struct)
- `OpenGraph.Book` (struct)
- `OpenGraph.Determiner` (enum)
- `OpenGraph.Error` (enum)
- `OpenGraph.Image` (struct)
- `OpenGraph.Kind` (enum)
- `OpenGraph.Locale` (struct)
- `OpenGraph.Locale.Error` (enum)
- `OpenGraph.Object` (struct)
- `OpenGraph.Pair` (struct)
- `OpenGraph.Profile` (struct)
- `OpenGraph.Profile.Gender` (enum)
- `OpenGraph.Video` (struct)
