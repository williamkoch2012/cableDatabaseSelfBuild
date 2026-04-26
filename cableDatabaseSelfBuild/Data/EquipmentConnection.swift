//
//  EquipmentConnections.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/21/26.
//

import Foundation
import SwiftData

@Model
final class EquipmentConnection: Identifiable {
    
    
    var id: String
    var portName: String
    var portNumber: Int
    var connectionType: String
    var hasIP: Bool
    var canTrunk:Bool
    var portSpec: String
    
    
    @Relationship(deleteRule: .cascade)
    var ipAddresses: [EquipmentIPAddress]?
    
    @Relationship(deleteRule: .cascade)
    var equipmentConnectionPoint: ConnectionPoint?
    
    @Relationship(deleteRule: .nullify, inverse: \Equipment.ports)
    var equipment: Equipment
    
    init(portName: String,
         connectionType: String,
         portNumber: Int,
         hasIP: Bool,
         canTrunk: Bool,
         portSpec: String,
         ipAddresses: [EquipmentIPAddress]?,
         equipment: Equipment
    ) {
        self.id = UUID().uuidString
        self.portName = portName
        self.connectionType = connectionType
        self.portNumber = portNumber
        self.hasIP = hasIP
        self.canTrunk = canTrunk
        self.portSpec = portSpec
        self.ipAddresses = ipAddresses
        self.equipment = equipment

    }
    
}
