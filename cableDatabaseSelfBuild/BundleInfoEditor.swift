//
//  BundleInfoEditor.swift
//  cableDatabaseSelfBuild
//

import Foundation
import SwiftUI
import SwiftData

struct BundleInfoEditor: View {
    @Environment(\.modelContext) private var context
    @Bindable var bundle: Bundle

    @Query private var settingsRows: [DocumentSettings]

    private var defaultUnit: LengthUnit {
        settingsRows.first?.defaultLengthUnit ?? .feet
    }

    var body: some View {
        VStack(alignment: .leading) {
            Text(bundle.name)
                .font(.appTitle)
                .padding(.leading, 15)
                .padding(.top, 15)

            HStack {
                VStack {
                    HStack {
                        Text("From: ")
                            .padding(.leading, 15)
                            .font(.appBody)
                        LocationSearchTextField(label: "From", location: $bundle.sourceLocation)
                    }
                    HStack {
                        Text("To: ")
                            .padding(.leading, 15)
                            .padding(.trailing, 17)
                        LocationSearchTextField(label: "To", location: $bundle.destLocation)
                    }
                }
            }

            List {
                ForEach(bundle.cables) { cable in
                    BundleCableRow(cable: cable, defaultUnit: defaultUnit)
                }
            }

            HStack {
                Button(action: addNewCableToBundle) {
                    Text("+")
                }
            }
        }
    }

    private func addNewCableToBundle() {
        let cable = Connectable(name: "New Cable", kind: .cable, bundle: bundle)
        context.insert(cable)
        let source = Port(owner: cable, name: "Source", index: 0, connectorType: "")
        let dest = Port(owner: cable, name: "Dest", index: 1, connectorType: "")
        cable.ports = [source, dest]
        context.insert(InternalLink(portA: source, portB: dest, kind: .cableEnds))
    }
}

private struct BundleCableRow: View {
    @Bindable var cable: Connectable
    let defaultUnit: LengthUnit

    var body: some View {
        HStack {
            TextField("Name", text: $cable.name)
                .font(.rowTitle)
                .keyboardShortcut(.downArrow, modifiers: .command)
            Spacer()
            if let measurement = cable.lengthMeasurement {
                let unit: UnitLength = cable.effectiveDisplayUnit(documentDefault: defaultUnit) == .meters ? .meters : .feet
                Text(measurement.converted(to: unit), format: .measurement(width: .abbreviated))
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    BundleInfoEditorPreviewHost()
}

private struct BundleInfoEditorPreviewHost: View {
    let container: ModelContainer
    let bundle: Bundle

    init() {
        let container = SeedData.makeInMemoryContainer()
        let descriptor = FetchDescriptor<Bundle>()
        let bundle = try! container.mainContext.fetch(descriptor).first!
        self.container = container
        self.bundle = bundle
    }

    var body: some View {
        BundleInfoEditor(bundle: bundle)
            .modelContainer(container)
    }
}
