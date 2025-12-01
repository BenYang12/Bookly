import Foundation

final class GoogleBooksService {
    static let shared = GoogleBooksService()
    private init() {}

    struct GoogleBooksResponse: Decodable {
        let items: [Volume]?
    }
    struct Volume: Decodable {
        let id: String
        let volumeInfo: VolumeInfo
    }
    struct VolumeInfo: Decodable {
        let title: String?
        let authors: [String]?
        let description: String?
        let categories: [String]?
        let imageLinks: ImageLinks?
    }

    struct ImageLinks: Decodable {
        let thumbnail: String?
    }
    
    
    func fetchSuggestions(for book: Book) async throws -> [SuggestedBook] { //fetching suggestions
        var query = book.title
        if !book.genre.isEmpty {
            query += " subject:\(book.genre)"
        }

        var components = URLComponents(string: "https://www.googleapis.com/books/v1/volumes")!
        components.queryItems = [
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "maxResults", value: "10"),
            URLQueryItem(name: "key", value: APIKeyManager.googleBooksAPIKey)
        ]
        
        

        guard let url = components.url else { throw URLError(.badURL) }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        
        
        let decoded = try JSONDecoder().decode(GoogleBooksResponse.self, from: data)
        let volumes = decoded.items ?? []

        var results: [SuggestedBook] = []

        for v in volumes {
            let info = v.volumeInfo
            let title = info.title ?? "Unknown Title" //defualt to Unknown/ not available if we couldn't get it
            let author = info.authors?.first ?? "Unknown Author"
            let description = info.description ?? "No description available."
            let thumb = info.imageLinks?.thumbnail?.asSecureURLString
            let url = thumb.flatMap { URL(string: $0) }

            if title.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
                == book.title.lowercased().trimmingCharacters(in: .whitespacesAndNewlines) {
                continue
            }

            
            

            results.append(
                SuggestedBook(
                    id: v.id,
                    title: title,
                    author: author,
                    description: description,
                    thumbnailURL: url
                )
            )
        }

        return Array(results.prefix(3))
    }
}
