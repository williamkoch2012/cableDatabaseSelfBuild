//
//  ConnectionPoint.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/22/26.
//

import Foundation
import SwiftData

@Model
final class ConnectionPoint: Identifiable {
    var name: String
    
    @Relationship(deleteRule: .nullify, inverse: \EquipmentConnection.portConnection)
    var equipmentConnection: EquipmentConnection
    
    @Relationship(deleteRule: .nullify, inverse: \Cable.destConnection)
    var receiver: Cable
    
    @Relationship(deleteRule: .nullify, inverse: \Cable.sourceConnection)
    var sender: Cable
}
