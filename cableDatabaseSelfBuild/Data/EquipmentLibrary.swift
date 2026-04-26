//
//  EquipmentLibrary.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/21/26.
//
//  Generic Library of equipment to be pulled from. I.e. video distribution equipment, com units, computers, etc.


import Foundation
import SwiftData

@Model
final class EquipmentLibrary: Identifiable {
    var id: String
    var model: String
    var manufacturer: String
    var powerDrawWatts: Int
    
    @Relationship(deleteRule: .cascade)
    var ports: [EquipmentLibraryPort]
    
    
    init(id: String,
         model: String,
         manufacturer: String,
         powerDrawWatts: Int,
         ports: [EquipmentLibraryPort]
    ) {
        self.id = id
        self.model = model
        self.manufacturer = manufacturer
        self.powerDrawWatts = powerDrawWatts
        self.ports = ports
    }
    
}
