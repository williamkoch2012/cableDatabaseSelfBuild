//
//  EquipmentIPAddress.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/21/26.
//

import Foundation
import SwiftData

@Model
final class EquipmentIPAddress: Identifiable {
    var id: String
    var name: String
    var ipAddress: String
    
    
    @Relationship(deleteRule: .nullify)
    var vlans: [networkVLANdef]

    
    init(name: String,
         ipAddress: String,
         vlans: [networkVLANdef]
    ) {
        self.id = UUID().uuidString
        self.name = name
        self.ipAddress = ipAddress
        self.vlans = vlans
    }
}
