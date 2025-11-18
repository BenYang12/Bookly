//
//  AddView.swift
//  Bookly
//
//  Created by Benjamin Yang on 11/17/25.
//

import Foundation
import SwiftUI

struct AddView: View {
    
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var title = ""
    @State private var author = ""
    @State private var notes = ""
    @State private var genre = "Horror"
    @State private var rating = 9
    
    let genres = ["Fiction", "Non-fiction", "Mystery", "Thriller", "Romance", "Fantasy", "Science Fiction", "Historical Fiction", "Young Adult", "Children’s", "Horror", "Adventure", "Literary Fiction", "Graphic Novels", "Biography", "Memoir", "Self-Help", "Poetry", "Drama", "Classic Literature", "Crime", "Dystopian", "Paranormal", "Contemporary Fiction", "Business", "Philosophy", "Religion", "Travel", "True Crime", "Science", "History"]
    
    var body: some View {
        NavigationStack{
            Form {
                Section{
                    TextField("Title", text: $title)
                    TextField("Author", text: $author)
                    Picker("Genre", selection: $genre){
                        ForEach(genres, id: \.self){
                            Text($0)
                        }
                    }
                }
                Section("Notes"){
                    TextEditor(text: $notes)
                    
                    Picker("Rating", selection: $rating){
                        ForEach(0..<11){
                            Text(String($0))
                        
                        }
                    }
                }
                
                Section{
                    Button("Save"){
                        let newBook = Book(author: author,
                                           title: title,
                                           genre: genre,
                                           rating: rating,
                                           notes: notes)
                        modelContext.insert(newBook)
                        dismiss()
                        
                    
                    }
                }
            }
            .navigationTitle("Add Book")
        }
    }
}

#Preview {
    AddView()
}
