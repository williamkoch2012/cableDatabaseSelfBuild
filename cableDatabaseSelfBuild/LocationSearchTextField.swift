//
//  LocationSearchTextField.swift
//  cableDatabaseSelfBuild
//
//  Created by William Koch on 4/30/26.
//

import Foundation
import SwiftUI
import SwiftData


struct LocationSearchTextField: View {
    
    @Environment(\.modelContext) private var context
    
    let label: String
    @Binding var location: Location?
    
    @Query(sort: \Location.name) private var allLocations: [Location]

    @State private var isEditing: Bool = false
    @State private var searchText: String = ""
    @State private var showSuggestions: Bool = false
    @FocusState private var isFocused: Bool

    private var matches: [Location] {
        guard !searchText.isEmpty else { return Array(allLocations.prefix(10)) }
        return allLocations
            .filter {$0.name.localizedCaseInsensitiveContains(searchText)}
            .prefix(10)
            .map { $0 }
        
    }
    private var hasExactMatch: Bool {
        allLocations.contains {
            $0.name.localizedCaseInsensitiveCompare(searchText) == .orderedSame
        }
    }
    
    var body: some View {
        TextField(label, text: $searchText)
            .textFieldStyle(.plain)
            .font(.appBody)
            .onAppear {
                searchText = self.location?.name ?? ""
            }
            .onChange(of: location) { _, newValue in
                if !isFocused {
                    searchText = newValue?.name ?? ""
                }
            }
            .onChange(of: isFocused) { _, focused in
                showSuggestions = focused
                if !focused {
                    commit()
                }
            }
            .onSubmit {
                commit()
                isFocused = false
            }
            .popover(isPresented: $showSuggestions, arrowEdge: .bottom) {
                suggestionList
            }
    }
    
    private var suggestionList: some View {
        VStack(spacing: 0) {
            if !matches.isEmpty {
                ForEach(matches) { match in
                    Button {
                        select(match)
                    } label: {
                        HStack {
                            Text(match.name)
                            Spacer()
                            if location == match {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
            
            if !searchText.isEmpty && !hasExactMatch {
                if !matches.isEmpty {
                    Divider()
                }
                Button {
                    createAndSelect()
                } label: {
                    HStack {
                        Image(systemName: "plus.circle")
                        Text("Create \"\(searchText)\"")
                        Spacer()
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .contentShape(Rectangle())
                    .foregroundStyle(.tint)
                }
                .buttonStyle(.plain)
            }
        }
        .frame(minWidth: 220)
    }
    
    private func select(_ match: Location) {
        location = match
        searchText = match.name
        isFocused = false
    }
    
    private func createAndSelect() {
        let newLocation = Location(name: searchText)
        context.insert(newLocation)
        location = newLocation
        isFocused = false
    }
    
    private func commit() {
        // Called on focus loss / Enter
        let trimmed = searchText.trimmingCharacters(in: .whitespaces)
        
        if trimmed.isEmpty {
            location = nil
            searchText = ""
            return
        }
        
        // Exact case-insensitive match → assign
        if let match = allLocations.first(where: {
            $0.name.localizedCaseInsensitiveCompare(trimmed) == .orderedSame
        }) {
            location = match
            searchText = match.name  // canonicalize to stored casing
            return
        }
        
        // No match — revert to current selection's name
        // (forces explicit create via the dropdown)
        searchText = location?.name ?? ""
    }
}
    

