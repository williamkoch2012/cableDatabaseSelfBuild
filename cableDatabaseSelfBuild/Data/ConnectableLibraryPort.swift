//
//  ConnectableLibraryPort.swift
//  cableDatabaseSelfBuild
//
//  Spec entry for a port on a ConnectableLibrary entry. Replaces
//  EquipmentLibraryPort. Real Port instances reference this via Port.librarySpec
//  for live propagation of library edits.
//

import Foundation
import SwiftData

@Model
final class ConnectableLibraryPort {
    @Relationship(inverse: \ConnectableLibrary.ports)
    var library: ConnectableLibrary

    var name: String
    var index: Int
    var connectorType: String
    var roleRaw: String
    var canHaveIP: Bool
    var canTrunk: Bool
    var portSpec: String?

    init(
        library: ConnectableLibrary,
        name: String,
        index: Int,
        connectorType: String,
        role: PortRole = .connector,
        canHaveIP: Bool = false,
        canTrunk: Bool = false,
        portSpec: String? = nil
    ) {
        self.library = library
        self.name = name
        self.index = index
        self.connectorType = connectorType
        self.roleRaw = role.rawValue
        self.canHaveIP = canHaveIP
        self.canTrunk = canTrunk
        self.portSpec = portSpec
    }
}

extension ConnectableLibraryPort {
    var role: PortRole {
        get { PortRole(rawValue: roleRaw) ?? .connector }
        set { roleRaw = newValue.rawValue }
    }
}
