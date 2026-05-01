//
//  BundleInfoEditor.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/29/26.
//

import Foundation
import SwiftUI
import SwiftData

struct BundleInfoEditor: View  {
    @Environment(\.modelContext) private var context
    @Bindable var cableBundle: CableBundle
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(cableBundle.name)
                .font(.appTitle)
                .padding(.leading, 15)
                .padding(.top, 15)
            
            //            TextField("Name", text: $cableBundle.name)
            HStack {
                VStack{
                    HStack{
                        Text("From: ")
                            .padding(.leading, 15)
                            .font(.appBody)
                        LocationSearchTextField(label: "To", location: $cableBundle.sourceLocation)
                    }
                    HStack{
                        Text("To: ")
                            .padding(.leading, 15)
                            .padding(.trailing, 17)
                        LocationSearchTextField(label: "From", location: $cableBundle.destLocation)
                    }
                }
                HStack {
                    Text("Length: ")
                        .font(.appBody)
                    TextField("Length", value: $cableBundle.bundleLength, format: .number)
                        .frame(width: 50)
                        .font(.appBody)
                        .padding(.trailing, 20)
                }
            }
            List {
                let cables = cableBundle.cables
                ForEach(cables) { cable in
                    bundleCableRow(cable: cable)
                }
                
            }
            HStack {
                Button(action: addNewCableToBundle) {
                    Text("+")
                }
            }
        }
    }
    func addNewCableToBundle() {
        let length = cableBundle.bundleLength
        let cable = Cable(name: "New Cable", sourceConnection: "", destConnection: "", cableLength: length, cableBundle: cableBundle)
        context.insert(cable)
    }
    struct bundleCableRow: View {
        @Bindable var cable: Cable
        var body: some View {
            HStack {
                TextField("Name", text: $cable.name)
                    .font(.rowTitle)
                    .keyboardShortcut(.downArrow, modifiers: .command)
            }
        }
    }

    
}





#Preview {
    BundleInfoEditorPreviewHost()
}

private struct BundleInfoEditorPreviewHost: View {
    let container: ModelContainer
    let snake: CableBundle

    init() {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(
            for: Cable.self, CableBundle.self, CableType.self, Location.self,
            configurations: config
        )
        let ctx = container.mainContext

        let hdmi = CableType(name: "HDMI",
                             sourceConnector: "HDMI-A", destinationConnector: "HDMI-A",
                             isMultiCable: false, isFiber: false)
        let xlr = CableType(name: "XLR",
                            sourceConnector: "XLR-M", destinationConnector: "XLR-F",
                            isMultiCable: false, isFiber: false)
        ctx.insert(hdmi); ctx.insert(xlr)

        let stage = Location(name: "Ampland")
        let foh = Location(name: "FOH")
        ctx.insert(stage); ctx.insert(foh)

        let snake = CableBundle(name: "FOH 1",
                                isExtension: false, bundleLength: 100,
                                group: "", cables: [],
                                sourceLocation: stage, destLocation: foh)
        ctx.insert(snake)

        for i in 1...4 {
            ctx.insert(Cable(name: "FOH Utility \(i)",
                             sourceConnection: "", destConnection: "",
                             cableLength: 100, group: "",
                             cableBundle: snake, cableType: xlr))
        }

        self.container = container
        self.snake = snake
    }

    var body: some View {
        BundleInfoEditor(cableBundle: snake)
            .modelContainer(container)
    }
}
