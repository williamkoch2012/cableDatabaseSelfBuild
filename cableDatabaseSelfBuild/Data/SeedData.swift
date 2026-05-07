//
//  SeedData.swift
//  cableDatabaseSelfBuild
//
//  Builds a representative V2 document for SwiftUI previews and manual smoke
//  tests. One location, one rack, one piece of equipment with a library spec,
//  a couple of cables patched into ports, and a bundle in a parallel group
//  with a shared schematic.
//

import Foundation
import SwiftData

enum SeedData {
    @MainActor
    static func populate(_ context: ModelContext) {
        _ = DocumentSettings.current(in: context)

        let stage = Location(name: "Stage")
        let foh = Location(name: "FOH")
        context.insert(stage)
        context.insert(foh)

        let stageRack = Rack(name: "Stage Rack A", location: stage)
        context.insert(stageRack)

        // Library: a small Yamaha-style console with 8 XLR in / 8 XLR out + 2 card slots.
        let cl5Library = ConnectableLibrary(
            name: "CL5",
            manufacturer: "Yamaha",
            kind: .equipment,
            powerDrawWatts: 250
        )
        context.insert(cl5Library)

        var libPorts: [ConnectableLibraryPort] = []
        for i in 1...8 {
            libPorts.append(ConnectableLibraryPort(
                library: cl5Library,
                name: "XLR In \(i)",
                index: i - 1,
                connectorType: "XLR",
                role: .connector
            ))
        }
        for i in 1...8 {
            libPorts.append(ConnectableLibraryPort(
                library: cl5Library,
                name: "XLR Out \(i)",
                index: 8 + (i - 1),
                connectorType: "XLR",
                role: .connector
            ))
        }
        for i in 1...2 {
            libPorts.append(ConnectableLibraryPort(
                library: cl5Library,
                name: "Slot \(i)",
                index: 16 + (i - 1),
                connectorType: "MY-Card",
                role: .slot
            ))
        }
        cl5Library.ports = libPorts

        // Concrete equipment instance stamped from the library.
        let console = Connectable(
            name: "FOH Console",
            kind: .equipment,
            librarySpec: cl5Library,
            location: foh,
            rack: stageRack
        )
        context.insert(console)
        console.ports = libPorts.map { libPort in
            Port(
                owner: console,
                name: libPort.name,
                index: libPort.index,
                connectorType: libPort.connectorType,
                role: libPort.role,
                librarySpec: libPort
            )
        }

        // Two cables with their own ports and an internal source<->dest link.
        func makeCable(name: String, lengthMeters: Double) -> Connectable {
            let cable = Connectable(
                name: name,
                kind: .cable,
                lengthMeters: lengthMeters
            )
            context.insert(cable)
            let source = Port(owner: cable, name: "Source", index: 0, connectorType: "XLR")
            let dest = Port(owner: cable, name: "Dest", index: 1, connectorType: "XLR")
            cable.ports = [source, dest]
            context.insert(InternalLink(portA: source, portB: dest, kind: .cableEnds))
            return cable
        }

        let cable1 = makeCable(name: "FOH1-CH1", lengthMeters: 30)
        let cable2 = makeCable(name: "FOH1-CH2", lengthMeters: 30)

        // Patch the dest end of each cable into the console's first two inputs.
        let consoleIn1 = console.ports.first { $0.name == "XLR In 1" }!
        let consoleIn2 = console.ports.first { $0.name == "XLR In 2" }!
        context.insert(Patch(portA: cable1.ports[1], portB: consoleIn1))
        context.insert(Patch(portA: cable2.ports[1], portB: consoleIn2))

        // Bundle + parallel group + schematic.
        let schematic = BundleSchematic(name: "FOH Snake")
        context.insert(schematic)
        let line1 = SchematicLine(
            schematic: schematic, name: "FOH1-CH1", index: 0,
            connectorTypeSource: "XLR", connectorTypeDest: "XLR"
        )
        let line2 = SchematicLine(
            schematic: schematic, name: "FOH1-CH2", index: 1,
            connectorTypeSource: "XLR", connectorTypeDest: "XLR"
        )
        schematic.lines = [line1, line2]

        let parallel = BundleParallelGroup(name: "FOH Run", schematic: schematic)
        context.insert(parallel)

        let foh1 = Bundle(
            name: "FOH 1",
            cables: [cable1, cable2],
            sourceLocation: stage,
            destLocation: foh,
            parallelGroup: parallel
        )
        context.insert(foh1)

        cable1.schematicLine = line1
        cable2.schematicLine = line2
    }

    /// Convenience for previews: builds an in-memory container with V2 schema
    /// and seeds it. Force-tries are acceptable in previews only.
    @MainActor
    static func makeInMemoryContainer() -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(
            for: Schema(versionedSchema: cableDatabaseSelfBuildSchemaV2.self),
            configurations: config
        )
        populate(container.mainContext)
        return container
    }
}
