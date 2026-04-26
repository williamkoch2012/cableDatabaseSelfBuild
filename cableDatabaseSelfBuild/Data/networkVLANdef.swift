//
//  networkVLANdef.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/21/26.
//

import Foundation
import SwiftData

@Model

final class networkVLANdef: Identifiable {
    var id: String
    var name: String
    var vlanID: Int
    
    init(id: String,
         name: String,
         vlanID: Int
    ) {
        self.id = UUID().uuidString
        self.name = name
        self.vlanID = vlanID
    }
}
