//
//  Rack.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/21/26.
//

import Foundation
import SwiftData

@Model

final class Rack: Identifiable, Equatable {
    var id: String
    var name: String
    
    @Relationship(deleteRule: .nullify)
    var location: Location
    
    @Relationship(deleteRule: .nullify)
    var cables: [Cable]?
    
    init(
        id: String,
        name: String,
        location: Location,
        cables: [Cable]? = nil
    ) {
        self.id = id
        self.name = name
        self.location = location
        self.cables = cables
    }
}
