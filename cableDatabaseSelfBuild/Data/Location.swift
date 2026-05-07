//
//  Location.swift
//  cableDatabaseSelfBuild
//

import Foundation
import SwiftData

@Model
final class Location {
    var name: String

    @Relationship(deleteRule: .nullify, inverse: \Rack.location)
    var racks: [Rack]?

    init(name: String, racks: [Rack]? = nil) {
        self.name = name
        self.racks = racks
    }
}
