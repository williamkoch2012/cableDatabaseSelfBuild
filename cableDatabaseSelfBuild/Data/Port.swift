//
//  Port.swift
//  cableDatabaseSelfBuild
//
//  A connection point on a Connectable. Replaces V1's ConnectionPoint and
//  EquipmentConnection, which were two parallel models for the same idea.
//

import Foundation
import SwiftData

enum PortRole: String, Codable, CaseIterable {
    case connector
    case slot
}

@Model
final class Port {
    @Relationship(inverse: \Connectable.ports)
    var owner: Connectable

    var name: String
    var index: Int
    var connectorType: String
    var roleRaw: String

    @Relationship(deleteRule: .nullify)
    var librarySpec: ConnectableLibraryPort?

    @Relationship(deleteRule: .cascade)
    var ipAddresses: [EquipmentIPAddress]?

    init(
        owner: Connectable,
        name: String,
        index: Int,
        connectorType: String,
        role: PortRole = .connector,
        librarySpec: ConnectableLibraryPort? = nil,
        ipAddresses: [EquipmentIPAddress]? = nil
    ) {
        self.owner = owner
        self.name = name
        self.index = index
        self.connectorType = connectorType
        self.roleRaw = role.rawValue
        self.librarySpec = librarySpec
        self.ipAddresses = ipAddresses
    }
}

extension Port {
    var role: PortRole {
        get { PortRole(rawValue: roleRaw) ?? .connector }
        set { roleRaw = newValue.rawValue }
    }
}
