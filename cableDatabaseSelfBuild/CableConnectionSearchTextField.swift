import SwiftUI
import SwiftData

// MARK: - Candidate Model

struct ConnectionCandidate: Identifiable, Hashable {
    enum Kind: Hashable {
        case cableEnd       // The unpatched end of a cable
        case equipmentPort  // A port on a device
    }
    
    let id: PersistentIdentifier
    let displayName: String     // What appears as the main label
    let detailName: String?     // Optional secondary line (device name, port type)
    let kind: Kind
}

// MARK: - The Field

struct ConnectionPickerField: View {
    @Environment(\.modelContext) private var context
    
    let label: String
    @Binding var selection: ConnectionPoint?
    
    @Query private var allCables: [Cable]
    @Query private var allEquipment: [Equipment]
    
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
                    commit()
                }
            }
            .onSubmit {
                if let first = filteredCandidates.first {
                    select(first)
                }
                isFocused = false
            }
            .popover(isPresented: $showSuggestions, arrowEdge: .bottom) {
                suggestionList
            }
    }
    
    // MARK: - Suggestions
    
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
                                select(candidate)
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
        .frame(minWidth: 260)
    }
    
    private func candidateRow(_ candidate: ConnectionCandidate) -> some View {
        HStack(spacing: 8) {
            Image(systemName: iconName(for: candidate.kind))
                .foregroundStyle(.secondary)
                .frame(width: 16)
            
            VStack(alignment: .leading, spacing: 1) {
                Text(candidate.displayName)
                    .font(.body)
                if let detail = candidate.detailName {
                    Text(detail)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .contentShape(Rectangle())
    }
    
    private func iconName(for kind: ConnectionCandidate.Kind) -> String {
        switch kind {
        case .cableEnd:      return "cable.connector"
        case .equipmentPort: return "rectangle.connected.to.line.below"
        }
    }
    
    // MARK: - Candidates
    
    /// All possible connection points, flattened from cables and equipment.
    private var allCandidates: [ConnectionCandidate] {
        var result: [ConnectionCandidate] = []
        
        // Cable ends — each cable contributes its source and dest as candidates
        // (Adjust this depending on which end you're picking for. For now, we
        // include any cable end that isn't already patched.)
        for cable in allCables {
            if let port = cable.sourcePort, port.mate == nil {
                result.append(ConnectionCandidate(
                    id: port.persistentModelID,
                    displayName: "\(cable.name) (source)",
                    detailName: cable.cableType?.name,
                    kind: .cableEnd
                ))
            }
            if let port = cable.destPort, port.mate == nil {
                result.append(ConnectionCandidate(
                    id: port.persistentModelID,
                    displayName: "\(cable.name) (dest)",
                    detailName: cable.cableType?.name,
                    kind: .cableEnd
                ))
            }
        }
        
        // Equipment ports — flatten each device's ports
        for equipment in allEquipment {
            for equipmentPort in equipment.ports {
                guard equipmentPort.equipmentConnectionPoint == nil else { continue }
                guard equipmentPort.equipmentConnectionPoint// skip already-patched
                    guard port.mate == nil else { continue } 
                    result.append(ConnectionCandidate(
                        id: port.persistentModelID,
                        displayName: "\(equipment.name) — \(port.label)",
                        detailName: port.signalType?.name,  // or whatever secondary info
                        kind: .equipmentPort
                    ))
                
            }
        }
        
        return result
    }
    
    private var filteredCandidates: [ConnectionCandidate] {
        guard !searchText.isEmpty else {
            return Array(allCandidates.prefix(20))
        }
        return allCandidates
            .filter {
                $0.displayName.localizedCaseInsensitiveContains(searchText)
                || ($0.detailName?.localizedCaseInsensitiveContains(searchText) ?? false)
            }
            .prefix(20)
            .map { $0 }
    }
    
    // MARK: - Selection
    
    private func select(_ candidate: ConnectionCandidate) {
        guard let point = context.model(for: candidate.id) as? ConnectionPoint else { return }
        selection = point
        searchText = candidate.displayName
        isFocused = false
    }
    
    private func commit() {
        // On focus loss with no exact match, revert display to current selection
        searchText = currentDisplayName
    }
    
    private var currentDisplayName: String {
        guard let selection = selection else { return "" }
        return describePoint(selection)
    }
    
    private func describePoint(_ point: ConnectionPoint) -> String {
        // Adjust this to match how you describe a ConnectionPoint
        if let equipment = point.equipmentConnectionPoint?.equipment {
            return "\(equipment.name) — \(point.equipmentConnectionPoint?.label ?? "?")"
        }
        if let cable = point.cableConnectionPoint {
            return cable.name
        }
        return "Unknown"
    }
}
