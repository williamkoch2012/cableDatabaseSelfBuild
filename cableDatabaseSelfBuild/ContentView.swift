//
//  ContentView.swift
//  cableDatabaseSelfBuild
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context

    @Query(sort: \Connectable.name) private var connectables: [Connectable]
    @Query(sort: \CableType.name) private var allCableTypes: [CableType]

    var body: some View {
        VStack {
            Text("Tap on this button to add data")
            Button("Add Cable") {
                addCable()
            }
            Table(connectables) {
                TableColumn("Name") { connectable in
                    @Bindable var connectable = connectable
                    TextField("Name", text: $connectable.name)
                }
                TableColumn("Kind") { connectable in
                    Text(connectable.kind.rawValue.capitalized)
                }
                TableColumn("Length") { connectable in
                    if let measurement = connectable.lengthMeasurement {
                        Text(measurement, format: .measurement(width: .abbreviated))
                    } else {
                        Text("—").foregroundStyle(.secondary)
                    }
                }
            }
        }
        .padding()
    }

    private func addCable() {
        let cable = Connectable(name: "New Cable", kind: .cable)
        context.insert(cable)
        let source = Port(owner: cable, name: "Source", index: 0, connectorType: "")
        let dest = Port(owner: cable, name: "Dest", index: 1, connectorType: "")
        cable.ports = [source, dest]
        context.insert(InternalLink(portA: source, portB: dest, kind: .cableEnds))
    }
}

#Preview {
    ContentView()
        .modelContainer(SeedData.makeInMemoryContainer())
}
