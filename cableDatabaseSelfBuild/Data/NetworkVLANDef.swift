//
//  NetworkVLANDef.swift
//  cableDatabaseSelfBuild
//

import Foundation
import SwiftData

@Model
final class NetworkVLANDef {
    var name: String
    var vlanID: Int

    init(name: String, vlanID: Int) {
        self.name = name
        self.vlanID = vlanID
    }
}
