//
//  Item.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/19/26.
//

import Foundation
import SwiftData

@Model
final class Cable: Identifiable {
    var name: String
    var sourceDeviceString: String?
    var sourceDevicePortString: String?
    var destDeviceString: String?
    var destDevicePortString: String?
    var sourceConnection: String
    var destConnection: String
    var cableLength: Int
    var group: String?
//    var isMultiCable: Bool
    
    @Relationship(inverse: \CableBundle.cables)
    var cableBundle: CableBundle?
    
    @Relationship(deleteRule: .nullify)
    var cableBundleTwins: [Cable]?
    
    @Relationship()
    var cableType: CableType?
    
    @Relationship(deleteRule: .cascade)
    var sourcePort: ConnectionPoint?
    
    @Relationship(deleteRule: .cascade)
    var destPort: ConnectionPoint?
    
    @Relationship(deleteRule: .nullify)
    var signalChain: SignalChain?
    
    @Relationship(deleteRule: .nullify, inverse: \Rack.cables)
    var rack: Rack?
    
    @Relationship(deleteRule: .nullify)
    var cableMultGroup: MultGroup?

    @Relationship(deleteRule: .nullify)
    var color: DataColor?
    
    init(name: String,
         sourcePort: ConnectionPoint? = nil,
         sourceConnection: String,
         destPort: ConnectionPoint? = nil,
         destConnection: String,
         cableLength: Int,
         group: String? = nil,
//         isMultiCable: Bool,
         cableBundle: CableBundle? = nil,
         cableBundleTwins: [Cable]? = nil,
         cableType: CableType? = nil,
         rack: Rack? = nil,
         cableMultGroup: MultGroup? = nil,
         color: DataColor? = nil
    ) {
        self.name = name
        self.sourcePort = sourcePort
        self.sourceConnection = sourceConnection
        self.destPort = destPort
        self.destConnection = destConnection
        self.cableLength = cableLength
//        self.isMultiCable = isMultiCable
        self.cableBundleTwins = cableBundleTwins
        self.rack = rack
        self.group = group
        self.cableBundle = cableBundle
        self.cableType = cableType
        self.cableMultGroup = cableMultGroup
        self.color = color
    }
}


extension Cable {
    var sourcePortDesc: String {
        let manual = sourceDeviceString ?? ""
        if !manual.isEmpty { return manual }
        return sourcePort?.ConnectionPortName ?? ""
    }
}
