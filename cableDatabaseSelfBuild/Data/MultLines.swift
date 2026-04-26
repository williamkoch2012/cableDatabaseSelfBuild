//
//  MultLines.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/23/26.
//

import Foundation
import SwiftData

@Model
final class MultLines: Identifiable {
    
    var name: String
    var lineNumber: Int
    
    @Relationship(deleteRule: .nullify, inverse: \MultGroup.multGroupLines)
    var multGroup: MultGroup
    
    init(name: String,
         lineNumber: Int,
         multGroup: MultGroup
    ) {
        self.name = name
        self.lineNumber = lineNumber
        self.multGroup = multGroup
    }
    
}
