import SwiftUI

extension Font {
    // Display
    static let displayXL  = Font.system(size: 36, weight: .bold,   design: .default)
    static let displayL   = Font.system(size: 28, weight: .bold,   design: .default)
    static let displayM   = Font.system(size: 22, weight: .semibold)

    // Body
    static let bodyL      = Font.system(size: 17, weight: .regular)
    static let bodyM      = Font.system(size: 15, weight: .regular)
    static let bodyS      = Font.system(size: 13, weight: .regular)

    // Label
    static let labelL     = Font.system(size: 15, weight: .medium)
    static let labelM     = Font.system(size: 13, weight: .medium)
    static let labelS     = Font.system(size: 11, weight: .medium)

    // Caption
    static let captionM   = Font.system(size: 12, weight: .regular)
    static let captionS   = Font.system(size: 10, weight: .regular)

    // Mono
    static let monoM      = Font.system(size: 14, weight: .regular, design: .monospaced)
}
