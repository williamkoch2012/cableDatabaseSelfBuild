//
//  CableView.swift
//  cableDatabaseSelfBuild
//

import SwiftUI
import SwiftData

struct BundledCableList: View {
    @Environment(\.modelContext) private var context

    @Query(sort: \Bundle.name) private var bundles: [Bundle]
    @Query(
        filter: #Predicate<Connectable> { $0.kindRaw == "cable" || $0.kindRaw == "multicable" },
        sort: \Connectable.name
    )
    private var allCables: [Connectable]

    @Query private var settingsRows: [DocumentSettings]

    @State private var bundlePendingDeletion: Bundle?

    private var defaultUnit: LengthUnit {
        settingsRows.first?.defaultLengthUnit ?? .feet
    }

    private var unbundledCables: [Connectable] {
        allCables.filter { $0.bundle == nil }
    }

    var body: some View {
        VStack {
            HStack {
                Button("New Bundle", action: newBundle)
                    .keyboardShortcut("n", modifiers: .command)
                    .padding(.top, 10)
            }
            List {
                ForEach(bundles) { bundle in
                    bundleSection(for: bundle)
                }
                if !unbundledCables.isEmpty {
                    unbundledSection
                }
            }
            .confirmationDialog(
                "Delete \(bundlePendingDeletion?.name ?? "bundle")?",
                isPresented: Binding(
                    get: { bundlePendingDeletion != nil },
                    set: { if !$0 { bundlePendingDeletion = nil } }
                ),
                titleVisibility: .visible,
                presenting: bundlePendingDeletion
            ) { bundle in
                Button("Delete Bundle, Keep Cables", role: .destructive) {
                    deleteBundleUnbundleCables(bundle)
                }
                Button("Delete Bundle and Cables", role: .destructive) {
                    deleteBundleWithCables(bundle)
                }
                Button("Cancel", role: .cancel) { }
            } message: { bundle in
                Text("\(bundle.cables.count) cable\(bundle.cables.count == 1 ? "" : "s") in this bundle. What would you like to do?")
            }
        }
        .onAppear {
            // Make sure the document has a settings row.
            _ = DocumentSettings.current(in: context)
        }
    }

    @ViewBuilder
    private func bundleSection(for bundle: Bundle) -> some View {
        Section {
            ForEach(bundle.cables) { cable in
                CableRow(cable: cable, defaultUnit: defaultUnit)
            }
        } header: {
            BundleSectionHeader(
                bundle: bundle,
                defaultUnit: defaultUnit,
                onAddCable: { addCable(to: bundle) },
                onRequestDelete: { bundlePendingDeletion = bundle }
            )
        }
    }

    @ViewBuilder
    private var unbundledSection: some View {
        Section {
            ForEach(unbundledCables) { cable in
                CableRow(cable: cable, defaultUnit: defaultUnit)
            }
        } header: {
            Text("Unbundled")
                .font(.largeTitle.bold())
                .foregroundStyle(.primary)
                .textCase(nil)
                .padding(.top, 16)
                .padding(.bottom, 4)
        }
    }

    private func newBundle() {
        let bundle = Bundle(name: "New Bundle")
        context.insert(bundle)
    }

    private func addCable(to bundle: Bundle) {
        let cable = Connectable(name: "New Cable", kind: .cable, bundle: bundle)
        context.insert(cable)
        let source = Port(owner: cable, name: "Source", index: 0, connectorType: "")
        let dest = Port(owner: cable, name: "Dest", index: 1, connectorType: "")
        cable.ports = [source, dest]
        context.insert(InternalLink(portA: source, portB: dest, kind: .cableEnds))
    }

    private func deleteBundleWithCables(_ bundle: Bundle) {
        for cable in bundle.cables {
            context.delete(cable)
        }
        context.delete(bundle)
    }

    private func deleteBundleUnbundleCables(_ bundle: Bundle) {
        context.delete(bundle)
    }
}

private struct BundleSectionHeader: View {
    let bundle: Bundle
    let defaultUnit: LengthUnit
    let onAddCable: () -> Void
    let onRequestDelete: () -> Void

    var body: some View {
        HStack(alignment: .bottom) {
            BundleTitleField(bundle: bundle)
                .frame(width: 200, alignment: .leading)
                .padding(.top, 16)
                .padding(.bottom, 4)
                .padding(.trailing, 10)
                .contextMenu { menuContent }

            VStack(alignment: .leading) {
                Text("From: " + (bundle.sourceLocation?.name ?? ""))
                Text("To: " + (bundle.destLocation?.name ?? ""))
            }
            .padding(.bottom, 4)

            Spacer()

            Text("\(bundle.cables.count) cable\(bundle.cables.count == 1 ? "" : "s")")
                .font(.subheadline.monospacedDigit())
                .foregroundStyle(.primary)
                .textCase(nil)
                .padding(.top, 16)
                .padding(.bottom, 4)
        }
        .contextMenu { menuContent }
    }

    @ViewBuilder
    private var menuContent: some View {
        Button("Add Cable to Bundle", action: onAddCable)
        Button("Delete Bundle", role: .destructive, action: onRequestDelete)
    }
}

private struct BundleTitleField: View {
    @Bindable var bundle: Bundle
    @FocusState private var isFocused: Bool

    var body: some View {
        TextField("Bundle Name", text: $bundle.name)
            .textFieldStyle(.plain)
            .font(.largeTitle.bold())
            .foregroundStyle(.primary)
            .textCase(nil)
            .focused($isFocused)
    }
}

struct CableRow: View {
    @Bindable var cable: Connectable
    let defaultUnit: LengthUnit

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            TextField("Name", text: $cable.name)
                .font(.headline)
                .frame(maxWidth: 100)

            if let typeName = cable.librarySpec?.name {
                Text(typeName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if let measurement = cable.lengthMeasurement {
                let unit: UnitLength = cable.effectiveDisplayUnit(documentDefault: defaultUnit) == .meters ? .meters : .feet
                Text(measurement.converted(to: unit), format: .measurement(width: .abbreviated))
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    BundledCableList()
        .modelContainer(SeedData.makeInMemoryContainer())
}
