//
//  MultGroup.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/23/26.
//

import Foundation
import SwiftData

@Model
final class MultGroup: Identifiable {
    var name: String
    
    @Relationship(deleteRule: .nullify, inverse: \Cable.cableMultGroup)
    var multGroupCables: [Cable]?
    
    @Relationship(deleteRule: .cascade)
    var multGroupLines: [MultLines]?
    
    init(name: String,
         multGroupCables: [Cable]? = nil,
         multGroupLines: [MultLines]? = nil
    ) {
        self.name = name
        self.multGroupCables = multGroupCables
        self.multGroupLines = multGroupLines
    }
}
