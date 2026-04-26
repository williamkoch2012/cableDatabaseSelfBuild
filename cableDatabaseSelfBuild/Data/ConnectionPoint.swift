//
//  ConnectionPoint.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/22/26.
//
//  Connection point definitions for every point where a connection is made.
//  Allows cables to be plugged into cables or into equipment ports.
import Foundation
import SwiftData

@Model
final class ConnectionPoint: Identifiable {
    var name: String                //May not be necessary?
    var connectorType: String       //XLR, Cat5, Ethercon
    var stringDeviceName: String?   //String in case no linked connection is defined
    var stringDevicePort: String?   //String in case no linked port is defined
    
    //If patch-point is equipment
    @Relationship(deleteRule: .nullify, inverse: \EquipmentConnection.equipmentConnectionPoint)
    var equipmentConnectionPoint: EquipmentConnection?
    //If patch-point is cable
    @Relationship(deleteRule: .nullify, inverse: \Cable.destPort)
    var cableConnectionPoint: Cable?
    
    
    //Connection point for cable or device, relationship links to connection point of barrel, cable, or device
    @Relationship
    var mate: ConnectionPoint?
    
    init(name: String,
         connectorType: String,
         equipmentConnectionPoint: EquipmentConnection,
         cableConnectionPoint: Cable? = nil,
         mate: ConnectionPoint? = nil
    ) {
        self.name = name
        self.connectorType = connectorType
        self.equipmentConnectionPoint = equipmentConnectionPoint
        self.cableConnectionPoint = cableConnectionPoint
        self.mate = mate
    }
}
extension ConnectionPoint {
    //Text for device, manually string input for stringDeviceName supercedes port connection.
    var ConnectionDeviceName: String? {
        if stringDeviceName != nil { return stringDeviceName }
        else {
            guard let mate = mate else { return nil }
            return mate.cableConnectionPoint?.name ?? mate.equipmentConnectionPoint?.equipment.name
        }
    }
    //Text for port, manually string input for stringDevicePort supercedes port connection.
    var ConnectionPortName: String? {
        if stringDevicePort != nil { return stringDevicePort }
        else {
            guard let mate = mate else { return nil }
            return mate.equipmentConnectionPoint?.portName ?? stringDevicePort
        }
    }
    
}
