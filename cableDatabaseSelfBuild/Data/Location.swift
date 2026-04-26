//
//  Locations.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/20/26.
//

import Foundation
import SwiftData

@Model

final class Location: Identifiable {
    
    var name: String
    
    @Relationship(deleteRule: .nullify)
    var racks: [Rack]?
    
    init(name: String, racks: [Rack]? = nil
    ) {
        self.name = name
        self.racks = racks
    }
    
}
