//
//  BundleGroup.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/20/26.
//

import Foundation
import SwiftData

@Model

final class BundleGroup: Identifiable {
    var name: String
    
    @Relationship(deleteRule: .nullify)
    var bundlesInGroup: [CableBundle]
    
    @Relationship(deleteRule: .nullify)
    var mainBundle: CableBundle
    
    init(name: String, bundlesInGroup: [CableBundle], mainBundle: CableBundle) {
        self.name = name
        self.bundlesInGroup = bundlesInGroup
        self.mainBundle = mainBundle
    }
}
