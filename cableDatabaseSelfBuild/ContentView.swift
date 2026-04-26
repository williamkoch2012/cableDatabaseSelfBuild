//
//  ContentView.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/19/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context
    
    @Query private var cables: [Cable]
    @Query private var allCableTypes: [CableType]
    
    
    var body: some View {
        VStack {
            Text("Tap on this button to add data")
            Button("Add an item") {
                addItem()
                
            }
            Table(cables) {
                TableColumn("Name") { cable in
                    @Bindable var cable = cable
                    TextField("Name", text: $cable.name)
                }
            TableColumn("Type") { cable in
                @Bindable var cable = cable
                
                Picker("Type", selection: $cable.cableType) {
                    Text("None").tag(CableType?.none)
                    ForEach(allCableTypes) { type in
                        Text(type.name).tag(Optional(type))
                    }
                }
                .labelsHidden()
            }
                TableColumn("Length") { cable in
                    @Bindable var cable = cable
                    TextField("Length", value: $cable.cableLength, format: .number)
                }
            }
            /*
            Table(cables) {
                    TableColumn("Name", value: \.name)
                    TableColumn("Type", value: \.cableType)
                    TableColumn("Length") { cable in
                        Text(cable.cableLength, format: .number)
                        // or: Text("\(cable.cableLength)")
                        // or with units: Text(Measurement(value: cable.cableLength, unit: UnitLength.feet), format: .measurement(width: .abbreviated))
                    }
                
            }*/
        }
        .padding()
    }
    func addItem() {
        // Create the item
        let cable = Cable(name: "Test", sourceConnection: "", destConnection: "", cableLength: 0, group: "")
        context.insert(cable)
    }
    func deleteCable( cable: Cable){
        context.delete(cable)
    }
}
#Preview {
    ContentViewPreviewHost()
}

private struct ContentViewPreviewHost: View {
    let container: ModelContainer

    init() {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(
            for: Cable.self, CableType.self,
            configurations: config
        )
        let ctx = container.mainContext

        for i in 0..<10 {
            ctx.insert(Cable(
                name: "Test \(i)",
                sourceConnection: "", destConnection: "",
                cableLength: 0, group: ""
            ))
        }

        self.container = container
    }

    var body: some View {
        ContentView()
            .modelContainer(container)
    }
}
