//
//  Bundle.swift
//  cableDatabaseSelfBuild
//
//  Organizational sleeve over a set of cable Connectables that physically
//  travel together. Replaces V1's CableBundle. Not part of the signal graph;
//  the signal graph is the Patch / InternalLink network on Ports.
//

import Foundation
import SwiftData

@Model
final class Bundle {
    var name: String
    var isExtension: Bool

    // Members must have kind == .cable or .multicable. Inverse on Connectable.bundle.
    @Relationship(deleteRule: .nullify, inverse: \Connectable.bundle)
    var cables: [Connectable]

    @Relationship(deleteRule: .nullify)
    var sourceLocation: Location?

    @Relationship(deleteRule: .nullify)
    var destLocation: Location?

    var parallelGroup: BundleParallelGroup?

    var functionalGroup: BundleFunctionalGroup?

    // Only set for ad-hoc bundles that aren't in a parallel group; otherwise
    // the schematic comes from parallelGroup.
    @Relationship(deleteRule: .nullify)
    var schematic: BundleSchematic?

    @Relationship(deleteRule: .nullify)
    var color: DataColor?

    init(
        name: String,
        isExtension: Bool = false,
        cables: [Connectable] = [],
        sourceLocation: Location? = nil,
        destLocation: Location? = nil,
        parallelGroup: BundleParallelGroup? = nil,
        functionalGroup: BundleFunctionalGroup? = nil,
        schematic: BundleSchematic? = nil,
        color: DataColor? = nil
    ) {
        self.name = name
        self.isExtension = isExtension
        self.cables = cables
        self.sourceLocation = sourceLocation
        self.destLocation = destLocation
        self.parallelGroup = parallelGroup
        self.functionalGroup = functionalGroup
        self.schematic = schematic
        self.color = color
    }
}

extension Bundle {
    var effectiveSchematic: BundleSchematic? {
        parallelGroup?.schematic ?? schematic
    }
}
