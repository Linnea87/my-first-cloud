//
//  FirebaseManager.swift
//  MyFirstCloud
//

import FirebaseFirestore

/// Hanterar alla anrop mot Firestore. Fyll i enligt README (async/await).
final class FirebaseManager {

  private let db = Firestore.firestore()

    /// Hämtar alla dokument i kollektionen `notes` och gör om dem till `CloudNote`.
    func fetchNotes() async -> [CloudNote] {
        do {
            let snapshot = try await db.collection("notes").getDocuments()
            return snapshot.documents.compactMap{ doc in
                try? doc.data(as: CloudNote.self)
            }
            
        } catch {
            print("Fel vid hämtning: \(error)")
            return []
        }
        
    }

    /// Sparar en ny anteckning som ett nytt dokument i kollektionen `notes`.
    func saveNote(text: String) async {
        do {
            let _ = try await db.collection("notes").addDocument(data: ["text": text])
        } catch {
            print("Fel vid sparning: \(error)")
        }
    }
}
