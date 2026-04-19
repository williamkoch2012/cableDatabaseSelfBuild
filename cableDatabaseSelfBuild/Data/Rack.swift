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
    var location: Locations
    
    
}
