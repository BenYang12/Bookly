//
//  book.swift
//  Bookly
//
//  Created by Benjamin Yang on 11/17/25.
//
import SwiftData
import Foundation

//proof of concept -> build database

@Model
class Book {
    var author: String
    var title: String
    var genre: String
    var rating: Int
    var notes: String
    
    init(author: String, title: String, genre: String, rating: Int, notes: String) {
        self.author = author
        self.title = title
        self.genre = genre
        self.rating = rating
        self.notes = notes
    }
    
}
