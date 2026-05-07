//
//  InternalLink.swift
//  cableDatabaseSelfBuild
//
//  Fixed wiring inside a single Connectable: cable source <-> dest, tail set
//  G-block pin <-> XLR fan-out, patch panel front <-> back, card edge <-> CL5
//  slot receptacle. Distinct from Patch because these are factory- or
//  library-defined, not user-editable in the field.
//

import Foundation
import SwiftData

enum InternalLinkKind: String, Codable, CaseIterable {
    case cableEnds        // source <-> dest of a cable
    case tailMapping      // tail set G-block pin <-> XLR fan-out
    case patchPanelThru   // patch panel front <-> back
    case cardSlot         // card edge <-> CL5 slot receptacle
}

@Model
final class InternalLink {
    @Relationship(deleteRule: .cascade)
    var portA: Port

    @Relationship(deleteRule: .cascade)
    var portB: Port

    var kindRaw: String
    var notes: String?

    init(portA: Port, portB: Port, kind: InternalLinkKind, notes: String? = nil) {
        self.portA = portA
        self.portB = portB
        self.kindRaw = kind.rawValue
        self.notes = notes
    }
}

extension InternalLink {
    var kind: InternalLinkKind {
        get { InternalLinkKind(rawValue: kindRaw) ?? .cableEnds }
        set { kindRaw = newValue.rawValue }
    }

    func other(than port: Port) -> Port? {
        if port.persistentModelID == portA.persistentModelID { return portB }
        if port.persistentModelID == portB.persistentModelID { return portA }
        return nil
    }
}
