//  AddView.swift

import Foundation
import SwiftUI
import SwiftData

struct AddView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss

    @State private var title = ""
    @State private var author = ""
    @State private var notes = ""
    @State private var genre = "Horror"
    @State private var rating = 7

    let genres = [
        "Fiction", "Non-fiction", "Mystery", "Thriller", "Romance",
        "Fantasy", "Science Fiction", "Historical Fiction", "Young Adult",
        "Children’s", "Horror", "Adventure", "Literary Fiction",
        "Graphic Novels", "Biography", "Memoir", "Self-Help",
        "Poetry", "Drama", "Classic Literature", "Crime", "Dystopian",
        "Paranormal", "Contemporary Fiction", "Business", "Philosophy",
        "Religion", "Travel", "True Crime", "Science", "History"
    ]

    //match this with the logo I generated (closest I could get to)
    private var creamBackground: Color {
        Color(red: 0.99, green: 0.96, blue: 0.90)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                creamBackground
                    .ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 22) {
                        VStack(alignment: .leading, spacing: 9) {
                            HStack {
                                
                                Image(systemName: "book.closed.fill")
                                    .font(.title2)
                                    .foregroundStyle(.white)
                                    .padding(10)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                                            .fill(Color.blue)
                                    )
                                
                                

                                VStack(alignment: .leading, spacing: 4) {
                                    Text("New Book")
                                        .font(.title2.bold())
                                    Text("Log a book you’ve just read!")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                                
                                
                                
                                
                                
                                Spacer()
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 19, style: .continuous)
                                .fill(Color.white)
                                .shadow(radius: 4, x: 0, y: 2)
                        )
                        .padding(.horizontal)
                        VStack(alignment: .leading, spacing: 16) {

                            
                            
                            
                            
                            
                            //Title + author
                            Group {
                                Text("Book Info")
                                    .font(.headline)
                                VStack(alignment: .leading, spacing: 9) {
                                    Text("Title")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                    

                                    TextField("The Great Gatsby", text: $title)
                                        .textInputAutocapitalization(.words)
                                        .padding(10)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(Color(.systemBackground))
                                        )
                                    
                                    
                                    
                                    
                                }
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Author")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                    TextField("F. Scott Fitzgerald", text: $author)
                                        .textInputAutocapitalization(.words)
                                        .padding(10)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(Color(.systemBackground))
                                        )
                                }
                            }
                            
                            
                            
                            
                            

                            //picker
                            VStack(alignment: .leading, spacing: 9) {
                                Text("Genre")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                Menu {
                                    Picker("Genre", selection: $genre) {
                                        ForEach(genres, id: \.self) { genre in
                                            Text(genre).tag(genre)
                                        }
                                    }
                                } label: {
                                    HStack {
                                        Text(genre.isEmpty ? "Select genre" : genre)
                                            .foregroundStyle(genre.isEmpty ? .secondary : .primary)
                                        Spacer()
                                        Image(systemName: "chevron.down")
                                            .font(.caption)
                                    }
                                    .padding(9)
                                    .background(
                                        RoundedRectangle(cornerRadius: 10)
                                            .fill(Color(.systemBackground))
                                    )
                                }
                            }
                            
                            
                            
                            
                            
                            
                            
                            

                            //Notes
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Notes")
                                    .font(.headline)
                                TextEditor(text: $notes)
                                    .frame(minHeight: 120)
                                    .padding(8)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color(.systemBackground))
                                    )
                            }

                            //Rating
                            VStack(alignment: .leading, spacing: 10) {
                                HStack {
                                    Text("Your Rating")
                                        .font(.headline)
                                    Spacer()
                                    Text("\(rating)/10")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }

                                HStack(spacing: 8) {
                                    ForEach(0..<11) { value in
                                        Button {
                                            rating = value
                                        } label: {
                                            Text("\(value)")
                                                .font(.caption2)
                                                .frame(width: 26, height: 26)
                                                .background(
                                                    Circle().fill(
                                                        value == rating
                                                        ? Color.blue
                                                        : Color(.systemBackground)
                                                    )
                                                )
                                                .foregroundStyle(
                                                    value == rating ? .white : .primary
                                                )
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .fill(Color.white)
                                .shadow(radius: 4, x: 0, y: 2)
                        )
                        .padding(.horizontal)
                        Button {
                            let newBook = Book(
                                author: author.trimmingCharacters(in: .whitespacesAndNewlines),
                                title: title.trimmingCharacters(in: .whitespacesAndNewlines),
                                genre: genre,
                                rating: rating,
                                notes: notes
                            )
                            modelContext.insert(newBook)
                            dismiss()
                        } label: {
                            Text("Save to Library")
                                .font(.headline)
                                .frame(maxWidth: .infinity, minHeight: 48)
                                .background(
                                    RoundedRectangle(cornerRadius: 14)
                                        .fill(
                                            title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                                            || author.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                                            ? Color.blue.opacity(0.4)
                                            : Color.blue
                                        )
                                )
                                .foregroundStyle(.white)
                        }
                        .buttonStyle(.plain)
                        
                        .padding(.horizontal)
                        
                        .padding(.bottom, 23)
                        
                        .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                                  || author.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                    .padding(.top, 16)
                }
            }
            .navigationTitle("Add Book")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AddView()
        .modelContainer(for: Book.self, inMemory: true)
}
