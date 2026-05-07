//
//  BundleFunctionalGroup.swift
//  cableDatabaseSelfBuild
//
//  Pure organizational tag for bundles that serve a shared purpose but go to
//  different destinations (e.g. pit player bundles, all in the pit area but
//  routed individually). No constraints — just a label for browsing.
//

import Foundation
import SwiftData

@Model
final class BundleFunctionalGroup {
    var name: String

    @Relationship(deleteRule: .nullify, inverse: \Bundle.functionalGroup)
    var bundles: [Bundle]

    init(name: String, bundles: [Bundle] = []) {
        self.name = name
        self.bundles = bundles
    }
}
