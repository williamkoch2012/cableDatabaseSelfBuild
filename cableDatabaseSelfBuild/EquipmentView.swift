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
    
    @Query private var equipment: [Equipment]
    
    var body: some View {
        VStack {
            Text("Equipment")
                .font(Font.largeTitle)
                .padding(.top, 20)
                .padding(.bottom, 16)
            List {
                
            }
        }
    }
}
#Preview {
    EquipmentView()
}
