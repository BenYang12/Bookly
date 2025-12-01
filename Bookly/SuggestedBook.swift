//  SuggestedBook.swift

import Foundation

struct SuggestedBook: Identifiable {
    let id: String
    let title: String
    let author: String
    let description: String
    let thumbnailURL: URL?
}

