//
//  bundle.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/19/26.
//

import Foundation
import SwiftData

@Model

final class CableBundle: Identifiable {
    var id: String
    var name: String
    var isExtension: Bool
    var bundleLength: Int
    
    @Relationship(deleteRule: .nullify)
    var cables: [Cable]
    
    @Relationship(deleteRule: .nullify)
    var sourceLocation: Location?
    
    @Relationship(deleteRule: .nullify)
    var destLocation: Location?
    
    @Relationship(deleteRule: .nullify, inverse: \BundleGroup.bundlesInGroup)
    var bundleGroupParent: BundleGroup?
    
    @Relationship(deleteRule: .nullify)
    var color: DataColor?
    
    
    init(name: String,
         isExtension: Bool,
         bundleLength: Int,
         group: String,
         cables: [Cable],
         sourceLocation: Location? = nil,
         destLocation: Location? = nil,
         bundleGroupParent: BundleGroup? = nil,
         color: DataColor? = nil
    ) {

        self.id = UUID().uuidString
        self.name = name
        self.isExtension = isExtension
        self.bundleLength = bundleLength
        self.cables = cables
        self.sourceLocation = sourceLocation
        self.destLocation = destLocation
        self.bundleGroupParent = bundleGroupParent
        self.color = color
    }
    
    
}

extension CableBundle {
    var bundleGroupSiblings: [CableBundle]? {
        guard let parent = bundleGroupParent else {return nil}
        return parent.bundlesInGroup.filter { $0 != self }
    }
}
