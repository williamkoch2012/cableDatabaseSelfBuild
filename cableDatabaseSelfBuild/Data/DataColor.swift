//
//  DataColor.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/23/26.
//

import Foundation
import SwiftData

@Model
final class DataColor: Identifiable {
    var name: String
    var bgColor: String
    var textColor: String
    
    init(name: String,
         bgColor: String,
         textColor: String) {
        self.name = name
        self.bgColor = bgColor
        self.textColor = textColor
    }
}

