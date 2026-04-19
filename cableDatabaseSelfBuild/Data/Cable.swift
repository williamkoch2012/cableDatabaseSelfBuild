//
//  Item.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/19/26.
//

import Foundation
import SwiftData

@Model
final class Cable: Identifiable {
    var id: String
    var name: String
    var sourcePort: String
    var sourceConnection: String
    var destPort: String
    var destConnection: String
    var cableLength: Int
    var rack: String
    var group: String
    
    @Relationship(inverse: \CableBundle.cables)
    var cableBundle: CableBundle?
    
    
    init(name: String, cableBundle?: CableBundle) {
        self.name = name
        self.id = UUID().uuidString
        self.sourcePort = ""
        self.sourceConnection = ""
        self.destPort = ""
        self.destConnection = ""
        self.cableLength = 0
        self.rack = ""
        self.group = ""
    }
}
