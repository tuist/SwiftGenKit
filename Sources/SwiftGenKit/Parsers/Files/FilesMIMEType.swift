//
// SwiftGenKit
// Copyright © 2022 SwiftGen
// MIT Licence
//

import Foundation
#if canImport(CoreServices)
import CoreServices
#endif

extension Files {
  static let defaultMIMEType = "application/octet-stream"

  static func mimeType(forExtension ext: String?) -> String {
    guard let ext = ext else { return defaultMIMEType }
    #if canImport(CoreServices)
    if let uti = UTTypeCreatePreferredIdentifierForTag(
      kUTTagClassFilenameExtension, ext as NSString, nil
    )?.takeRetainedValue(),
      let mimetype = UTTypeCopyPreferredTagWithClass(uti, kUTTagClassMIMEType)?.takeRetainedValue() {
      return mimetype as String
    }
    return defaultMIMEType
    #else
    return mimeTypesByExtension[ext.lowercased()] ?? defaultMIMEType
    #endif
  }
}
