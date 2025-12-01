//  BookDetailView.swift

import SwiftUI
import SwiftData

struct BookDetailView: View {
    let book: Book

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(book.title)
                        .font(.title)
                        .bold()
                    
                    Text(book.author)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                    
                    Text("Genre: \(book.genre)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    Text("Rating: \(book.rating)/10")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                
                
                
                Divider()
                
                
                
                
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Notes")
                        .font(.headline)
                    if book.notes.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        Text("No notes yet.")
                            .foregroundStyle(.secondary)
                    } else {
                        Text(book.notes)
                    }
                }

                Divider()

                VStack(alignment: .leading, spacing: 8) {
                    Text("Recommended for you")
                        .font(.headline)

                    RecommendationsInlineView(seedBook: book)
                }
            }
            .padding()
        }
        .navigationTitle("Book Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        //dummy
        let preview = Book(author: "Author", title: "Preview Book", genre: "Fiction", rating: 8, notes: "Some notes")
        BookDetailView(book: preview)
    }
}
