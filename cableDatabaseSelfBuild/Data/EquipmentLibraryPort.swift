//
//  EquipmentLibraryPorts.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/21/26.
//

import Foundation
import SwiftData

@Model
final class EquipmentLibraryPort: Identifiable {
    var connectionType: String
    var portName: String
    var portNumber: String
    var hasIP: Bool
    var canTrunk: Bool
    var portSpec: String
    
    init(connectionType: String,
         portName: String,
         portNumber: String,
         hasIP: Bool,
         canTrunk: Bool,
         portSpec: String
    ) {
        self.connectionType = connectionType
        self.portName = portName
        self.portNumber = portNumber
        self.hasIP = hasIP
        self.canTrunk = canTrunk
        self.portSpec = portSpec
    }
}
