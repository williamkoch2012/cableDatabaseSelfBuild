//
//  CableView.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/19/26.
//

import SwiftUI
import SwiftData

struct BundledCableList: View {
    @Environment(\.modelContext) private var context
    
    @Query(sort: \CableBundle.name) private var bundles: [CableBundle]
    @Query(sort: \Cable.name) private var allCables: [Cable]
    
    @State private var bundlePendingDeletion: CableBundle?

    private var unbundledCables: [Cable] {
        allCables.filter { $0.cableBundle == nil }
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
                    section(
                        title: bundle.name,
                        from: bundle.sourceLocation?.name ?? "",
                        to: bundle.destLocation?.name ?? "",
                        length: String(bundle.bundleLength),
                        cables: bundle.cables,
                        cableBundle: bundle
                    )
                }
                if !unbundledCables.isEmpty {
                    section(title: "Unbundled", from: "", to: "", length: "", cables: unbundledCables, cableBundle: nil)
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
                    deleteBundleUnbundleCables(cableBundle: bundle)
                }
                Button("Delete Bundle and Cables", role: .destructive) {
                    deleteBundleWithCables(cableBundle: bundle, cables: bundle.cables)
                }
                Button("Cancel", role: .cancel) { }
            } message: { bundle in
                Text("\(bundle.cables.count) cable\(bundle.cables.count == 1 ? "" : "s") in this bundle. What would you like to do?")
            }
        }
    }

    private func section(title: String, from: String, to: String, length: String, cables: [Cable], cableBundle: CableBundle?) -> some View {

        return Section {
            ForEach(cables) { cable in
                CableRow(cable: cable)
            }
        } header: {
            HStack(alignment: .bottom) {
                BundleTitleField(cableBundle: cableBundle, fallbackTitle: title)
                    .frame(width: 200, alignment: .leading)
                    .padding(.top, 16)
                    .padding(.bottom, 4)
                    .padding(.trailing, 10)
                    .contextMenu {
                        if cableBundle != nil {
                            bundleContextMenu(for: cableBundle!)
                        }
                    }
                
                VStack(alignment: .leading) {
                    Text("From: " + from)
                    Text("To: " + to)
                }
                .padding(.bottom, 4)
                
                Spacer()
                
                Text("250")
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(.primary)
                    .textCase(nil)
                    .padding(.top, 16)
                    .padding(.bottom, 4)
            }
            .contextMenu {
                
                if cableBundle != nil {
                    bundleContextMenu(for: cableBundle!)
                }
            }
        }
    }
    @ViewBuilder
    private func bundleContextMenu(for cableBundle: CableBundle) -> some View {
           Button { } label: {
                Label("Create Extension", systemImage: "")
            }


            Button {
                addCableToBundle(cableBundle: cableBundle)
            } label: {
                Label("Add Cable to Bundle", systemImage: "")
            }
            Button { } label: {
                Label("Assign to Bundle Group", systemImage: "")
            }
            Button(role: .destructive) {
                bundlePendingDeletion = cableBundle
            } label: {
                Label("Delete Bundle", systemImage: "trash")
            }
    }
    
    func newBundle() {
        let cableBundle = CableBundle(
            name: "New Bundle",
            isExtension: true,
            bundleLength: 0,
            group: "",
            cables: []
        )
        context.insert(cableBundle)
    }
    
    func addCableToBundle(cableBundle: CableBundle) {
        let cable = Cable(
            name: "New Cable",
            sourceConnection: "",
            destConnection: "",
            cableLength: cableBundle.bundleLength,
            cableBundle: cableBundle
        )
        context.insert(cable)
    }
    
    func deleteBundleWithCables(cableBundle: CableBundle, cables: [Cable]) {
        for cable in cables {
            context.delete(cable)
        }
        context.delete(cableBundle)
    }
    
    func deleteBundleUnbundleCables(cableBundle: CableBundle) {
        context.delete(cableBundle)
    }
    
    func deleteCable(cable: Cable) {
        context.delete(cable)
    }
}

private struct BundleTitleField: View {
    let cableBundle: CableBundle?
    let fallbackTitle: String
    
    @FocusState private var isFocused: Bool
    
    var body: some View {
        if let cableBundle {
            @Bindable var cableBundle = cableBundle
            
            TextField("Bundle Name", text: $cableBundle.name)
                .textFieldStyle(.plain)
                .font(.largeTitle.bold())
                .foregroundStyle(.primary)
                .textCase(nil)
                .focused($isFocused)
        } else {
            Text(fallbackTitle)
                .font(.largeTitle.bold())
                .foregroundStyle(.primary)
                .textCase(nil)
        }
    }
}


struct CableRow: View {
    @Bindable var cable: Cable
    
    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            TextField("Name", text: $cable.name)
                .font(.headline)
                .frame(maxWidth: 100)
            if let typeName = cable.cableType?.name {
                Text(typeName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            TextField("Source Device", text: $cable.sourceConnection)
            Spacer()
            Text("\(cable.cableLength) ft")
                .font(.subheadline.monospacedDigit())
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

struct CablePatch: View {
    var body: some View {
        
    }
}

#Preview {
    BundledCableListPreviewHost()
}

private struct BundledCableListPreviewHost: View {
    let container: ModelContainer

    init() {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(
            for: Cable.self, CableBundle.self, CableType.self, Location.self,
            configurations: config
        )
        let ctx = container.mainContext

        // Cable types
        let hdmi = CableType(name: "HDMI",
                             sourceConnector: "HDMI-A", destinationConnector: "HDMI-A",
                             isMultiCable: false, isFiber: false)
        let xlr = CableType(name: "XLR",
                            sourceConnector: "XLR-M", destinationConnector: "XLR-F",
                            isMultiCable: false, isFiber: false)
        ctx.insert(hdmi); ctx.insert(xlr)

        // Locations + bundles
        let stage = Location(name: "Ampland")
        let foh = Location(name: "FOH")
        ctx.insert(stage); ctx.insert(foh)

        let snake = CableBundle(name: "FOH 1",
                                isExtension: false, bundleLength: 100,
                                group: "", cables: [],
                                sourceLocation: stage, destLocation: foh)
        let video = CableBundle(name: "Video Run",
                                isExtension: false, bundleLength: 50,
                                group: "", cables: [],
                                sourceLocation: stage, destLocation: foh)
        ctx.insert(snake); ctx.insert(video)

        for i in 1...4 {
            ctx.insert(Cable(name: "FOH Utility \(i)",
                             sourceConnection: "", destConnection: "",
                             cableLength: 100, group: "",
                             cableBundle: snake, cableType: xlr))
        }
        for i in 1...2 {
            ctx.insert(Cable(name: "Video \(i)",
                             sourceConnection: "", destConnection: "",
                             cableLength: 50, group: "",
                             cableBundle: video, cableType: hdmi))
        }
        for i in 1...3 {
            ctx.insert(Cable(name: "Loose \(i)",
                             sourceConnection: "", destConnection: "",
                             cableLength: 10, group: "",
                             cableBundle: nil, cableType: hdmi))
        }

        self.container = container
    }

    var body: some View {
        BundledCableList()
            .modelContainer(container)
    }
}
