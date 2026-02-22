//
//  NoteViewModel.swift
//  FirebaseLab
//  Roll : 2107018
//  Created by sorup rohan on 19/2/26.
//

import Foundation

import FirebaseFirestore
import FirebaseAuth
import FirebaseFirestoreSwift

struct Note: Identifiable, Codable {
    @DocumentID var id: String?
    var title: String
    var content: String
}

class FirestoreManager: ObservableObject {
    private var db = Firestore.firestore()
    @Published var notes = [Note]()
    
    // Get current user UID
    private var userID: String? {
        Auth.auth().currentUser?.uid
    }
    
    // MARK: - Create Note
    func addNote(title: String, content: String) {
        guard let uid = userID else { return }
        
        let newNote = Note(title: title, content: content)
        
        do {
            _ = try db.collection("users")
                .document(uid)
                .collection("notes")
                .addDocument(from: newNote)
        } catch {
            print("Error adding document: \(error)")
        }
    }
    
    // MARK: - Read Notes
    func getNotes() {
        guard let uid = userID else { return }
        
        db.collection("users")
            .document(uid)
            .collection("notes")
            .order(by: "title")
            .addSnapshotListener { snapshot, error in
                
                if let error = error {
                    print("Error getting notes: \(error)")
                    return
                }
                
                self.notes = snapshot?.documents.compactMap { document in
                    try? document.data(as: Note.self)
                } ?? []
            }
    }
    
    // MARK: - Update Note
    func updateNote(note: Note) {
        guard let uid = userID,
              let noteID = note.id else { return }
        
        do {
            try db.collection("users")
                .document(uid)
                .collection("notes")
                .document(noteID)
                .setData(from: note)
        } catch {
            print("Error updating note: \(error)")
        }
    }
    
    // MARK: - Delete Note
    func deleteNote(note: Note) {
        guard let uid = userID,
              let noteID = note.id else { return }
        
        db.collection("users")
            .document(uid)
            .collection("notes")
            .document(noteID)
            .delete { error in
                if let error = error {
                    print("Error deleting note: \(error)")
                }
            }
    }
}
