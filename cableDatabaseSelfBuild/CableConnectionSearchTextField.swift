//
//  CableConnectionSearchTextField.swift
//  cableDatabaseSelfBuild
//
//  ConnectablePortPicker: a type-ahead picker that selects an unpatched Port
//  to bind into a Patch. Walks the graph: every Port across every Connectable
//  whose role is .connector and which has no Patch referencing it yet.
//

import SwiftUI
import SwiftData

struct ConnectablePortPicker: View {
    @Environment(\.modelContext) private var context

    let label: String
    @Binding var selection: Port?

    @Query private var allConnectables: [Connectable]
    @Query private var allPatches: [Patch]

    @State private var searchText: String = ""
    @State private var showSuggestions: Bool = false
    @FocusState private var isFocused: Bool

    var body: some View {
        TextField(label, text: $searchText)
            .textFieldStyle(.plain)
            .focused($isFocused)
            .onAppear {
                searchText = currentDisplayName
            }
            .onChange(of: selection) { _, _ in
                if !isFocused {
                    searchText = currentDisplayName
                }
            }
            .onChange(of: isFocused) { _, focused in
                showSuggestions = focused
                if !focused {
                    searchText = currentDisplayName
                }
            }
            .onSubmit {
                if let first = filteredCandidates.first {
                    select(first.port)
                }
                isFocused = false
            }
            .popover(isPresented: $showSuggestions, arrowEdge: .bottom) {
                suggestionList
            }
    }

    private var suggestionList: some View {
        VStack(spacing: 0) {
            if filteredCandidates.isEmpty {
                Text(searchText.isEmpty ? "Type to search" : "No matches")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 0) {
                        ForEach(filteredCandidates) { candidate in
                            Button {
                                select(candidate.port)
                            } label: {
                                candidateRow(candidate)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .frame(maxHeight: 280)
            }
        }
        .frame(minWidth: 280)
    }

    private func candidateRow(_ candidate: Candidate) -> some View {
        HStack(spacing: 8) {
            Image(systemName: candidate.iconName)
                .foregroundStyle(.secondary)
                .frame(width: 16)
            VStack(alignment: .leading, spacing: 1) {
                Text(candidate.primary).font(.body)
                Text(candidate.secondary)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .contentShape(Rectangle())
    }

    // MARK: - Candidate generation

    private struct Candidate: Identifiable {
        let port: Port
        let primary: String     // owner name
        let secondary: String   // port name + connector type
        let iconName: String
        var id: PersistentIdentifier { port.persistentModelID }
    }

    /// All candidate ports: connector-role ports that aren't already in a Patch.
    private var allCandidates: [Candidate] {
        let patchedIDs = Set(allPatches.flatMap {
            [$0.portA.persistentModelID, $0.portB.persistentModelID]
        })

        var result: [Candidate] = []
        for connectable in allConnectables {
            for port in connectable.ports where port.role == .connector {
                if patchedIDs.contains(port.persistentModelID) { continue }
                result.append(Candidate(
                    port: port,
                    primary: connectable.name,
                    secondary: "\(port.name) — \(port.connectorType)",
                    iconName: iconName(for: connectable.kind)
                ))
            }
        }
        return result
    }

    private var filteredCandidates: [Candidate] {
        let trimmed = searchText.trimmingCharacters(in: .whitespaces)
        let pool: [Candidate]
        if trimmed.isEmpty {
            pool = allCandidates
        } else {
            pool = allCandidates.filter {
                $0.primary.localizedCaseInsensitiveContains(trimmed)
                || $0.secondary.localizedCaseInsensitiveContains(trimmed)
            }
        }
        return Array(pool.prefix(20))
    }

    private func iconName(for kind: ConnectableKind) -> String {
        switch kind {
        case .cable, .multicable: return "cable.connector"
        case .equipment, .card:   return "rectangle.connected.to.line.below"
        case .tail:               return "point.3.connected.trianglepath.dotted"
        case .patchPanel:         return "rectangle.split.2x2"
        case .barrel:             return "arrow.left.and.right"
        case .placeholder:        return "questionmark.circle"
        }
    }

    // MARK: - Selection

    private func select(_ port: Port) {
        selection = port
        searchText = describe(port)
        isFocused = false
    }

    private var currentDisplayName: String {
        guard let selection else { return "" }
        return describe(selection)
    }

    private func describe(_ port: Port) -> String {
        "\(port.owner.name) — \(port.name)"
    }
}

#Preview {
    ConnectionPickerPreviewHost()
        .modelContainer(SeedData.makeInMemoryContainer())
}

private struct ConnectionPickerPreviewHost: View {
    @State private var selection: Port?
    var body: some View {
        Form {
            ConnectablePortPicker(label: "Patch into", selection: $selection)
        }
        .frame(width: 360, height: 120)
    }
}
