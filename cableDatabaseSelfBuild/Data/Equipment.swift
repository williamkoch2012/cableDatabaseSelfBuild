//
//  Equipment.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/21/26.
//

import Foundation
import SwiftData

@Model

final class Equipment: Identifiable {
    var name: String
    var deviceDescription: String?
    
    
    @Relationship(deleteRule: .cascade)
    var ports: [EquipmentConnection]
    
    @Relationship(deleteRule: .nullify)
    var location: Location?
    
    @Relationship(deleteRule: .nullify)
    var rack: Rack?
    
    init(name: String,
         ports: [EquipmentConnection]
    ) {
        self.name = name
        self.ports = ports
    }
}
