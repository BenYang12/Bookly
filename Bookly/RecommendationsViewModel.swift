import Foundation
import Observation
import SwiftData

@Observable
final class RecommendationsViewModel {
    var suggestions: [SuggestedBook] = []
    var isLoading = false
    var errorMessage: String?

    @MainActor //async func means try/catch needed
    func loadSuggestions(for book: Book) async {
        isLoading = true
        errorMessage = nil
        suggestions = []

        
      
        do {
            let results = try await GoogleBooksService.shared.fetchSuggestions(for: book)
            suggestions = results
            isLoading = false
        } catch {
            isLoading = false
            errorMessage = "Couldn't load suggestions. Please try again."
        }
    }
    
    
    
    
    
    
    @MainActor
    func loadAllRecommendations(using context: ModelContext) async {
        isLoading = true
        errorMessage = nil
        suggestions = []

        do {
            let descriptor = FetchDescriptor<Book>()
            let books = try context.fetch(descriptor)

            var collected: [String: SuggestedBook] = [:]

            for book in books {
                do {
                    let recs = try await GoogleBooksService.shared.fetchSuggestions(for: book)
                    for r in recs {
                        collected[r.id] = r 
                    }
                } catch {
                    print("Error fetching for \(book.title): \(error)")
                }
            }

            suggestions = Array(collected.values)
            isLoading = false

        } catch {
            isLoading = false
            errorMessage = "Could not load recommendations."
        }
    }
}
