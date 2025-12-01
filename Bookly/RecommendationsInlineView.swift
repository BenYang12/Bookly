//  RecommendationsInlineView.swift

import SwiftUI
import Observation

struct RecommendationsInlineView: View {
    let seedBook: Book
    @State private var vm = RecommendationsViewModel()

    var body: some View {
        Group {
            if vm.isLoading {
                ProgressView("Loading suggestions...") //loading screen
            } else if let message = vm.errorMessage {
                Text(message)//error encountered
                    .font(.caption)
                    .foregroundStyle(.secondary)
            } else if vm.suggestions.isEmpty {
                Text("No suggestions found yet.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            } else {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(vm.suggestions) { suggestion in
                        HStack(alignment: .top, spacing: 12) {
                            if let url = suggestion.thumbnailURL {
                                AsyncImage(url: url) { phase in
                                    switch phase {
                                    case .empty:
                                        ProgressView()
                                            .frame(width: 60, height: 90)
                                        
                                        
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 60, height: 90)
                                            .clipped()
                                        
                                        
                                    case .failure:
                                        Rectangle()
                                            .fill(.gray.opacity(0.3))
                                            .frame(width: 60, height: 90)
                                        
                                        
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                            } else {
                                Rectangle()
                                    .fill(.gray.opacity(0.3))
                                    .frame(width: 60, height: 90)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Text(suggestion.title)
                                    .font(.subheadline)
                                    .bold()
                                
                                
                                Text(suggestion.author)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                
                                
                                Text(suggestion.description)
                                    .font(.caption)
                                    .lineLimit(3)
                            }
                        }
                    }
                }
            }
        }
        .task {
            await vm.loadSuggestions(for: seedBook)
        }
    }
}
