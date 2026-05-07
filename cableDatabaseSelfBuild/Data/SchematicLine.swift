//
//  SchematicLine.swift
//  cableDatabaseSelfBuild
//
//  One logical line within a BundleSchematic. Cable Connectables in a bundle
//  reference a SchematicLine via Connectable.schematicLine to bind a physical
//  cable to its logical identity.
//

import Foundation
import SwiftData

@Model
final class SchematicLine {
    @Relationship(inverse: \BundleSchematic.lines)
    var schematic: BundleSchematic

    var name: String
    var index: Int
    var connectorTypeSource: String
    var connectorTypeDest: String

    @Relationship(inverse: \Connectable.schematicLine)
    var instances: [Connectable]?

    init(
        schematic: BundleSchematic,
        name: String,
        index: Int,
        connectorTypeSource: String,
        connectorTypeDest: String,
        instances: [Connectable]? = nil
    ) {
        self.schematic = schematic
        self.name = name
        self.index = index
        self.connectorTypeSource = connectorTypeSource
        self.connectorTypeDest = connectorTypeDest
        self.instances = instances
    }
}
