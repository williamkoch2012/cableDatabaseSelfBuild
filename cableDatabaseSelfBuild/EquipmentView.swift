//
//  EquipmentView.swift
//  cableDatabaseSelfBuild
//

import SwiftUI
import SwiftData

struct EquipmentView: View {
    @Environment(\.modelContext) private var context

    @Query(
        filter: #Predicate<Connectable> { $0.kindRaw == "equipment" },
        sort: \Connectable.name
    )
    private var equipment: [Connectable]

    @State private var selection: Connectable?

    var body: some View {
        VStack {
            Text("Equipment")
                .font(.largeTitle)
                .padding(.top, 20)
                .padding(.bottom, 16)
            HStack {
                List(selection: $selection) {
                    ForEach(equipment) { device in
                        Text(device.name).tag(Optional(device))
                    }
                }
                .frame(maxWidth: 240)

                List {
                    if let device = selection {
                        ForEach(device.ports.sorted(by: { $0.index < $1.index })) { port in
                            HStack {
                                Text(port.name)
                                Spacer()
                                Text(port.connectorType)
                                    .foregroundStyle(.secondary)
                                    .font(.caption)
                            }
                        }
                    } else {
                        Text("Select a device").foregroundStyle(.secondary)
                    }
                }
            }
        }
    }
}

#Preview {
    EquipmentView()
        .modelContainer(SeedData.makeInMemoryContainer())
}
