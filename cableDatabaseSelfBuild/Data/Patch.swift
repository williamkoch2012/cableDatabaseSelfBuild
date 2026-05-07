//
//  Patch.swift
//  cableDatabaseSelfBuild
//
//  A user-editable connection between two Ports. Standalone @Model rather
//  than a self-relationship on Port, because SwiftData self-rel-as-own-inverse
//  is broken and we want to attach metadata (notes, future show/venue assignment).
//
//  Convention: portA is the upstream/source-side port. Enforced in code, not
//  schema, because many patches are bidirectional (Cat5, mult-thrus).
//

import Foundation
import SwiftData

@Model
final class Patch {
    // Cascade direction: when a Port is deleted, the Patch referencing it goes
    // away. Patches never own Ports — that's why no inverse is declared on Port.
    @Relationship(deleteRule: .cascade)
    var portA: Port

    @Relationship(deleteRule: .cascade)
    var portB: Port

    var notes: String?

    init(portA: Port, portB: Port, notes: String? = nil) {
        self.portA = portA
        self.portB = portB
        self.notes = notes
    }
}

extension Patch {
    var upstream: Port { portA }
    var downstream: Port { portB }

    func other(than port: Port) -> Port? {
        if port.persistentModelID == portA.persistentModelID { return portB }
        if port.persistentModelID == portB.persistentModelID { return portA }
        return nil
    }
}
