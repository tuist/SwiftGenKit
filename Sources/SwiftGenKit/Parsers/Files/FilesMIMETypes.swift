//
// SwiftGenKit
// Copyright © 2022 SwiftGen
// MIT Licence
//

#if !canImport(CoreServices)
extension Files {
  /// MIME types macOS's UTType database reports for common resource extensions, so that
  /// accessors generated on Linux match those generated on macOS.
  static let mimeTypesByExtension: [String: String] = [
    "mp4": "video/mp4",
    "svg": "image/svg+xml",
    "txt": "text/plain",
  ]
}
#endif
