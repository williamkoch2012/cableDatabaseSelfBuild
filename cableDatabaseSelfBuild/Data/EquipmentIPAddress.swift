//
//  EquipmentIPAddress.swift
//  cableDatabaseSelfBuild
//

import Foundation
import SwiftData

@Model
final class EquipmentIPAddress {
    var name: String
    var ipAddress: String

    @Relationship(deleteRule: .nullify)
    var vlans: [NetworkVLANDef]

    init(name: String, ipAddress: String, vlans: [NetworkVLANDef] = []) {
        self.name = name
        self.ipAddress = ipAddress
        self.vlans = vlans
    }
}
