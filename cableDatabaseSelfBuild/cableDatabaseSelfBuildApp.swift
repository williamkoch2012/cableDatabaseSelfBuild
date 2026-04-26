//
//  cableDatabaseSelfBuildApp.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/19/26.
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
        .modelContainer(for: Cable.self)
        .modelContainer(for: CableBundle.self)
    }
}

extension UTType {
    static var itemDocument: UTType {
        UTType(importedAs: "com.example.item-document")
    }
}

struct cableDatabaseSelfBuildMigrationPlan: SchemaMigrationPlan {
    static var schemas: [VersionedSchema.Type] = [
        cableDatabaseSelfBuildVersionedSchema.self,
    ]

    static var stages: [MigrationStage] = [
        // Stages of migration between VersionedSchema, if required.
    ]
}

struct cableDatabaseSelfBuildVersionedSchema: VersionedSchema {
    static var versionIdentifier = Schema.Version(1, 0, 0)

    static var models: [any PersistentModel.Type] = [
        BundleGroup.self,
        Cable.self,
        CableBundle.self,
        CableType.self,
        ConnectionPoint.self,
        DataColor.self,
        Equipment.self,
        EquipmentConnection.self,
        EquipmentIPAddress.self,
        EquipmentLibrary.self,
        EquipmentLibraryPort.self,
        Location.self,
        MultGroup.self,
        MultLines.self,
        networkVLANdef.self,
        Rack.self, 
        SignalChain.self
    ]
}
