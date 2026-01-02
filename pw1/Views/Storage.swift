//
//  Storage.swift
//  pw1
//
//  Created by Kyryll Kochkin on 01/01/26.
//

import SwiftUI

struct Storage: View {
    @State private var notes: [String] = []
    @State private var newNote: String = ""
    @State private var showSuccess: Bool = false
    
    private let storageKey = "savedNotes"
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                
                // Input field
                HStack {
                    TextField("Enter a note...", text: $newNote)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button(action: saveNote) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .disabled(newNote.isEmpty)
                }
                .padding(.horizontal)
                
                // Success animation
                if showSuccess {
                    Text("Saved!")
                        .foregroundColor(.green)
                        .font(.headline)
                        .transition(.scale.combined(with: .opacity))
                }
                
                // Notes list
                if notes.isEmpty {
                    Spacer()
                    Text("No notes yet")
                        .foregroundColor(.gray)
                    Text("Add your first note above")
                        .foregroundColor(.gray)
                        .font(.caption)
                    Spacer()
                } else {
                    List {
                        ForEach(notes, id: \.self) { note in
                            Text(note)
                        }
                        .onDelete(perform: deleteNote)
                    }
                    .listStyle(PlainListStyle())
                }
            }
            .navigationTitle("Local Storage")
            .onAppear {
                loadNotes()
            }
            .toolbar {
                EditButton()
            }
        }
    }
    
    // MARK: - UserDefaults Storage Functions
    
    func loadNotes() {
        if let savedNotes = UserDefaults.standard.stringArray(forKey: storageKey) {
            notes = savedNotes
        }
    }
    
    func saveNote() {
        guard !newNote.isEmpty else { return }
        
        notes.insert(newNote, at: 0)
        UserDefaults.standard.set(notes, forKey: storageKey)
        newNote = ""
        
        // Success animation
        withAnimation(.spring()) {
            showSuccess = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation {
                showSuccess = false
            }
        }
    }
    
    func deleteNote(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
        UserDefaults.standard.set(notes, forKey: storageKey)
    }
}

#Preview {
    Storage()
}
