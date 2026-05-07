//
//  cableDatabaseSelfBuildApp.swift
//  cableDatabaseSelfBuild
//

import SwiftUI
import SwiftData
import UniformTypeIdentifiers

@main
struct cableDatabaseSelfBuildApp: App {
    var body: some Scene {
        DocumentGroup(editing: .itemDocument, migrationPlan: cableDatabaseSelfBuildMigrationPlan.self) {
            BundledCableList()
        }
    }
}

extension UTType {
    static var itemDocument: UTType {
        UTType(importedAs: "com.example.item-document")
    }
}

struct cableDatabaseSelfBuildMigrationPlan: SchemaMigrationPlan {
    static var schemas: [VersionedSchema.Type] = [
        cableDatabaseSelfBuildSchemaV2.self,
    ]

    static var stages: [MigrationStage] = []
}

struct cableDatabaseSelfBuildSchemaV2: VersionedSchema {
    static var versionIdentifier = Schema.Version(2, 0, 0)

    static var models: [any PersistentModel.Type] = [
        // Core graph
        Connectable.self,
        Port.self,
        Patch.self,
        InternalLink.self,

        // Library
        ConnectableLibrary.self,
        ConnectableLibraryPort.self,
        LibraryInternalLink.self,

        // Bundles & schematics
        Bundle.self,
        BundleSchematic.self,
        SchematicLine.self,
        BundleParallelGroup.self,
        BundleFunctionalGroup.self,

        // Document settings
        DocumentSettings.self,

        // Lookup / shared
        Location.self,
        Rack.self,
        CableType.self,
        DataColor.self,
        EquipmentIPAddress.self,
        NetworkVLANDef.self,
    ]
}
