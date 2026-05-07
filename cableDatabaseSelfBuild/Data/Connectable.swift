//
//  Connectable.swift
//  cableDatabaseSelfBuild
//
//  Unified model for any physical thing in the signal graph: a cable, a
//  multicable, an equipment unit, a card, a tail set, a patch panel, a barrel,
//  or a placeholder for a not-yet-modeled device.
//

import Foundation
import SwiftData

enum ConnectableKind: String, Codable, CaseIterable {
    case cable
    case equipment
    case multicable
    case tail
    case card
    case patchPanel
    case barrel
    case placeholder
}

enum LengthUnit: String, Codable, CaseIterable {
    case feet
    case meters
}

@Model
final class Connectable {
    var name: String
    var kindRaw: String
    var notes: String?

    // Length is canonical-meters. Only meaningful for kind in {cable, multicable, tail}.
    var lengthMeters: Double?
    // nil = use document default
    var lengthDisplayUnitRaw: String?

    @Relationship(deleteRule: .nullify)
    var librarySpec: ConnectableLibrary?

    // Ownership tree: cards inside equipment, mult-pairs inside multicable.
    var parent: Connectable?

    @Relationship(deleteRule: .cascade, inverse: \Connectable.parent)
    var children: [Connectable]?

    @Relationship(deleteRule: .cascade)
    var ports: [Port]

    @Relationship(deleteRule: .nullify)
    var location: Location?

    @Relationship(deleteRule: .nullify)
    var rack: Rack?

    // Bundle membership; inverse declared on Bundle.cables. Only cables/multicables.
    var bundle: Bundle?

    @Relationship(deleteRule: .nullify)
    var schematicLine: SchematicLine?

    @Relationship(deleteRule: .nullify)
    var color: DataColor?

    init(
        name: String,
        kind: ConnectableKind,
        notes: String? = nil,
        lengthMeters: Double? = nil,
        lengthDisplayUnit: LengthUnit? = nil,
        librarySpec: ConnectableLibrary? = nil,
        parent: Connectable? = nil,
        ports: [Port] = [],
        location: Location? = nil,
        rack: Rack? = nil,
        bundle: Bundle? = nil,
        schematicLine: SchematicLine? = nil,
        color: DataColor? = nil
    ) {
        self.name = name
        self.kindRaw = kind.rawValue
        self.notes = notes
        self.lengthMeters = lengthMeters
        self.lengthDisplayUnitRaw = lengthDisplayUnit?.rawValue
        self.librarySpec = librarySpec
        self.parent = parent
        self.ports = ports
        self.location = location
        self.rack = rack
        self.bundle = bundle
        self.schematicLine = schematicLine
        self.color = color
    }
}

extension Connectable {
    var kind: ConnectableKind {
        get { ConnectableKind(rawValue: kindRaw) ?? .placeholder }
        set { kindRaw = newValue.rawValue }
    }

    var lengthDisplayUnit: LengthUnit? {
        get { lengthDisplayUnitRaw.flatMap(LengthUnit.init(rawValue:)) }
        set { lengthDisplayUnitRaw = newValue?.rawValue }
    }

    /// Resolves the per-Connectable override against the document default.
    func effectiveDisplayUnit(documentDefault: LengthUnit) -> LengthUnit {
        lengthDisplayUnit ?? documentDefault
    }

    /// Returns a Foundation `Measurement` for formatting via `MeasurementFormatter`.
    var lengthMeasurement: Measurement<UnitLength>? {
        guard let lengthMeters else { return nil }
        return Measurement(value: lengthMeters, unit: .meters)
    }
}
