//
//  BundleGroup.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/20/26.
//

import Foundation
import SwiftData

@Model

final class BundleGroup: Identifiable, Codable {
    var id: String
    var name: String
    
    @Relationship(deleteRule: .nullify, inverse: \CableBundle.bundleGroup)
    var bundlesInGroup: [CableBundle]
    
    init(name: String) {
        self.id = UUID().uuidString
        self.name = name
    }
}
