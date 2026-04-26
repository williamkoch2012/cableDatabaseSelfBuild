//
//  CableTypes.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/20/26.
//
import Foundation
import SwiftData

@Model
final class CableType: Identifiable {
    var id: String
    var name: String
    var sourceConnector: String
    var destinationConnector: String
    var isMultiCable: Bool
    var lineCount: Int?
    var isFiber: Bool
    
    
    init(name: String,
         sourceConnector: String,
         destinationConnector: String,
         isMultiCable: Bool,
         lineCount: Int? = nil,
         isFiber: Bool
    ) {
        self.id = UUID().uuidString
        self.name = name
        self.sourceConnector = sourceConnector
        self.destinationConnector = destinationConnector
        self.isMultiCable = isMultiCable
        self.lineCount = lineCount
        self.isFiber = isFiber
    }
}
