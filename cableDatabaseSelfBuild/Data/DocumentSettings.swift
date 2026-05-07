//
//  DocumentSettings.swift
//  cableDatabaseSelfBuild
//
//  Singleton-per-document settings record. Fetch via @Query, ensure exactly
//  one row exists on document open. Holds doc-wide preferences like the
//  default length unit; per-Connectable overrides take precedence.
//

import Foundation
import SwiftData

@Model
final class DocumentSettings {
    var defaultLengthUnitRaw: String

    init(defaultLengthUnit: LengthUnit = .feet) {
        self.defaultLengthUnitRaw = defaultLengthUnit.rawValue
    }
}

extension DocumentSettings {
    var defaultLengthUnit: LengthUnit {
        get { LengthUnit(rawValue: defaultLengthUnitRaw) ?? .feet }
        set { defaultLengthUnitRaw = newValue.rawValue }
    }

    /// Fetch-or-create the singleton row. Call from view layer after the
    /// document is opened. Prefer this over inserting blindly.
    static func current(in context: ModelContext) -> DocumentSettings {
        let descriptor = FetchDescriptor<DocumentSettings>()
        if let existing = try? context.fetch(descriptor).first {
            return existing
        }
        let fresh = DocumentSettings()
        context.insert(fresh)
        return fresh
    }
}
