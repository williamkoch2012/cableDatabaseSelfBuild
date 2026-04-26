//
//  SignalChain.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/22/26.
//



//  Definition of cable path from point a to point b.
import Foundation
import SwiftData

@Model
final class SignalChain: Identifiable {
    var name: String
    
    @Relationship(deleteRule: .nullify, inverse: \Cable.signalChain)
    var cables: [Cable]
    
    @Relationship(deleteRule: .nullify)
    var sourcePort: EquipmentConnection
    
    @Relationship(deleteRule: .nullify)
    var destPort: EquipmentConnection
    
    init(name: String,
         cables: [Cable],
         sourcePort: EquipmentConnection,
         destPort: EquipmentConnection
    ) {
        self.name = name
        self.cables = cables
        self.sourcePort = sourcePort
        self.destPort = destPort
    }
}
