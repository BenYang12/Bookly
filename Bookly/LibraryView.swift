//  LibraryView.swift

import SwiftUI
import SwiftData

struct LibraryView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Book.title, order: .forward) private var books: [Book]

    @State private var showingAddScreen = false

   //universal background color
    private var creamBackground: Color {
        Color(red: 0.99, green: 0.96, blue: 0.90)
    }

    var body: some View {
        ZStack {
            creamBackground
                .ignoresSafeArea()
            if books.isEmpty {
                VStack(spacing: 15) {
                    Image(systemName: "books.vertical")
                        .font(.system(size: 50))
                        .foregroundStyle(.blue)

                    
                    Text("No books yet")
                        .font(.title2.bold())

                    
                    
                    
                    Text("Tap the + button to add your first book")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    Button {
                        showingAddScreen.toggle() //flip this
                    } label: {
                        Label("Add Book", systemImage: "plus")
                            .font(.headline)
                            .padding(.horizontal, 20)
                        
                            .padding(.vertical, 10)
                            .background(
                                Capsule()
                                    .fill(Color.blue)
                            )
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                    
                }
                .padding()
            } else {
                List {
                    ForEach(books) { book in
                        NavigationLink {
                            BookDetailView(book: book)
                        } label: {
                            BookRowCard(book: book)
                        }
                        .listRowBackground(Color.clear)
                    }
                    .onDelete(perform: deleteBooks)
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
        .navigationTitle("My Library")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                
                Button {
                    showingAddScreen.toggle()
                } label: {
                    Label("Add Book", systemImage: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddScreen) {
            AddView()
        }
    }
    
    
    
    
    
    
    

    private func deleteBooks(at offsets: IndexSet) { //delete function
        for index in offsets {
            let book = books[index]
            modelContext.delete(book)
        }
    }
}
private struct BookRowCard: View {
    let book: Book
    private var accentColor: Color {
        switch book.rating {
        case 8...10: return .green
        case 5...7:  return .orange
        default:     return .red
        }
    }

    
    
    
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            
            
            
            //colored stripe
            RoundedRectangle(cornerRadius: 10)
                .fill(accentColor.opacity(0.85))
                .frame(width: 6)

            VStack(alignment: .leading, spacing: 6) {
                Text(book.title)
                    .font(.headline)

                Text(book.author)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 9) {
                    //Genre
                    if !book.genre.isEmpty {
                        Text(book.genre)
                            .font(.caption2)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(
                                Capsule()
                                    .fill(Color.blue.opacity(0.08))
                            )
                            .foregroundStyle(.blue)
                    }
                    
                    
                    
                    

                    //rating
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                        Text("\(book.rating)/10")
                            .font(.caption2)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        Capsule()
                            .fill(accentColor.opacity(0.12))
                    )
                    .foregroundStyle(accentColor)
                }
            }
            
            
            
            
            
            

            Spacer()

            
            
            
            
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, 4)
        }
        .padding(10)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 2)
        )
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        LibraryView()
    }
    .modelContainer(for: Book.self, inMemory: true)
}
