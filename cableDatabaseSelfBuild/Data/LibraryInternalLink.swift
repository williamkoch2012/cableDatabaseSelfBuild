//
//  LibraryInternalLink.swift
//  cableDatabaseSelfBuild
//
//  Template wiring shipped with a ConnectableLibrary entry. When a Connectable
//  is stamped from a library, real InternalLink rows are created from these
//  templates by matching port indices.
//

import Foundation
import SwiftData

@Model
final class LibraryInternalLink {
    @Relationship(inverse: \ConnectableLibrary.internalLinkTemplates)
    var library: ConnectableLibrary

    // Indices into ConnectableLibrary.ports — stable across renames.
    var portAIndex: Int
    var portBIndex: Int
    var kindRaw: String

    init(library: ConnectableLibrary, portAIndex: Int, portBIndex: Int, kind: InternalLinkKind) {
        self.library = library
        self.portAIndex = portAIndex
        self.portBIndex = portBIndex
        self.kindRaw = kind.rawValue
    }
}

extension LibraryInternalLink {
    var kind: InternalLinkKind {
        get { InternalLinkKind(rawValue: kindRaw) ?? .cableEnds }
        set { kindRaw = newValue.rawValue }
    }
}
