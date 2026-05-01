//
//  Fonts.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/30/26.
//

import Foundation
import SwiftUI

extension Font {
    static func helvetica(size: CGFloat, weight: Weight = .regular) -> Font {
        let name: String
        switch weight {
        case .bold:       name = "HelveticaNeue-Bold"
        case .semibold:   name = "HelveticaNeue-Medium"
        case .medium:     name = "HelveticaNeue-Medium"
        case .light:      name = "HelveticaNeue-Light"
        case .thin:       name = "HelveticaNeue-Thin"
        case .ultraLight: name = "HelveticaNeue-UltraLight"
        default:          name = "HelveticaNeue"
        }
        return .custom(name, size: size)
    }
}

extension Font {
    static let appTitle = Font.helvetica(size: 28, weight: .bold)
    static let appHeadline = Font.helvetica(size: 18, weight: .medium)
    static let appBody = Font.helvetica(size: 14)
    static let rowTitle  = Font.helvetica(size: 14, weight: .semibold)
    static let appCaption = Font.helvetica(size: 11)
}
