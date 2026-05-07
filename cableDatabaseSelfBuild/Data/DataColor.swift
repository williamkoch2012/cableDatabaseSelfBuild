//
//  DataColor.swift
//  cableDatabaseSelfBuild
//

import Foundation
import SwiftData

@Model
final class DataColor {
    var name: String
    var bgColor: String
    var textColor: String

    init(name: String, bgColor: String, textColor: String) {
        self.name = name
        self.bgColor = bgColor
        self.textColor = textColor
    }
}
