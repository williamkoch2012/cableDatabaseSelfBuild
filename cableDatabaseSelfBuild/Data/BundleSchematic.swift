//
//  BundleSchematic.swift
//  cableDatabaseSelfBuild
//
//  Logical template defining the lines a bundle should carry. Multiple Bundle
//  instances (e.g. FOH 1 and FOH 1 Extension) can share one schematic, so the
//  same logical line "FOH1-CH1" exists once across both bundles.
//

import Foundation
import SwiftData

@Model
final class BundleSchematic {
    var name: String

    @Relationship(deleteRule: .cascade)
    var lines: [SchematicLine]

    init(name: String, lines: [SchematicLine] = []) {
        self.name = name
        self.lines = lines
    }
}
