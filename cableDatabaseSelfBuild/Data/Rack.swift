//
//  Rack.swift
//  cableDatabaseSelfBuild
//

import Foundation
import SwiftData

@Model
final class Rack {
    var name: String

    @Relationship(deleteRule: .nullify)
    var location: Location?

    @Relationship(deleteRule: .nullify, inverse: \Connectable.rack)
    var connectables: [Connectable]?

    init(name: String, location: Location? = nil, connectables: [Connectable]? = nil) {
        self.name = name
        self.location = location
        self.connectables = connectables
    }
}
