//
//  Equipment View.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/24/26.
//
import SwiftUI
import SwiftData

struct EquipmentView: View {
    
    @Environment(\.modelContext) private var context
    
    @Query private var equipments: [Equipment]
    
    var body: some View {
        VStack {
            Text("Equipment")
                .font(Font.largeTitle)
                .padding(.top, 20)
                .padding(.bottom, 16)
            HStack {
                List {
                    ForEach(equipments) { equipment in
                        equipment.name
                    }
                }
                List {
                    
                }
            }
           
        }
    }
}
#Preview {
    EquipmentView()
}
