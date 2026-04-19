//
//  bundle.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/19/26.
//

import Foundation
import SwiftData

@Model

final class CableBundle: Identifiable {
    var id: String
    var name: String
    var bundleGroup: String
    var isExtension: Bool
    var bundleLength: Int
    var group: String
    
    @Relationship(deleteRule: .nullify)
    var cables: [Cable]
    
    @Relationship(deleteRule: .nullify)
    var sourceLocation: Locations
    
    @Relationship(deleteRule: .nullify)
    var destLocation: Locations
    
    
    init(name: String) {
        self.id = UUID().uuidString
        self.name = name
        self.bundleGroup = ""
        self.isExtension = false
        self.bundleLength = 0
        self.group = ""
    }
    
    
}
