//
//  BundleParallelGroup.swift
//  cableDatabaseSelfBuild
//
//  Sibling bundles running parallel to the same destination, e.g. FOH 1 / FOH 2
//  / FOH 3. Shares a single BundleSchematic so the logical line set is
//  consistent across the parallel runs and cables can be moved between
//  bundles to balance them.
//

import Foundation
import SwiftData

@Model
final class BundleParallelGroup {
    var name: String

    @Relationship(deleteRule: .nullify, inverse: \Bundle.parallelGroup)
    var bundles: [Bundle]

    @Relationship(deleteRule: .nullify)
    var schematic: BundleSchematic?

    init(name: String, bundles: [Bundle] = [], schematic: BundleSchematic? = nil) {
        self.name = name
        self.bundles = bundles
        self.schematic = schematic
    }
}
