//
//  ConnectableLibrary.swift
//  cableDatabaseSelfBuild
//
//  Spec catalog entry for any kind of Connectable. Replaces V1's
//  EquipmentLibrary; generalized so cables, multicables, tails, patch panels,
//  cards, and equipment all use the same library mechanism.
//

import Foundation
import SwiftData

@Model
final class ConnectableLibrary {
    var name: String
    var manufacturer: String
    var kindRaw: String
    var powerDrawWatts: Int?

    @Relationship(deleteRule: .cascade)
    var ports: [ConnectableLibraryPort]

    @Relationship(deleteRule: .cascade)
    var internalLinkTemplates: [LibraryInternalLink]?

    init(
        name: String,
        manufacturer: String,
        kind: ConnectableKind,
        powerDrawWatts: Int? = nil,
        ports: [ConnectableLibraryPort] = [],
        internalLinkTemplates: [LibraryInternalLink]? = nil
    ) {
        self.name = name
        self.manufacturer = manufacturer
        self.kindRaw = kind.rawValue
        self.powerDrawWatts = powerDrawWatts
        self.ports = ports
        self.internalLinkTemplates = internalLinkTemplates
    }
}

extension ConnectableLibrary {
    var kind: ConnectableKind {
        get { ConnectableKind(rawValue: kindRaw) ?? .equipment }
        set { kindRaw = newValue.rawValue }
    }
}
