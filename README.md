# SwiftGenKit (Tuist fork)

The parsers of [SwiftGen](https://github.com/SwiftGen/SwiftGen) 6.6.3, which Tuist uses to synthesize
resource accessors, made to build on Linux. Upstream SwiftGen supports macOS only and has had no release
since March 2024.

Changes from upstream:

- Only the `SwiftGenKit` library remains: no `swiftgen` CLI, bundled templates or Colors parser.
- Strings/Stringsdict, Plist, JSON, YAML, Files and Assets parsers build on every platform. Without
  CoreFoundation, number types come from `NSNumber.objCType`; without CoreServices, Files looks MIME
  types up in a table of the values macOS reports.
- Fonts, Core Data and Interface Builder parsers stay macOS-only: they need CoreText, `NSPredicate` and
  Kanna (libxml2), and the code generated from them needs UIKit, AppKit or CoreData anyway.

`swift test` runs SwiftGenKit's own test suite: 94 tests on macOS, 73 on Linux.

MIT licensed, see LICENCE.
