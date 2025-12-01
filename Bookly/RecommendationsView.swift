import SwiftUI
import SwiftData

struct RecommendationsView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var vm = RecommendationsViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                if vm.isLoading {
                    ProgressView("Fetching recommendations...") //loading screen
                        .padding(.top)
                }
                else if let error = vm.errorMessage { //error
                    Text(error)
                        .foregroundStyle(.secondary)
                        .padding(.top)
                }
                else if vm.suggestions.isEmpty { //case where my user opens it before logging anything
                    ContentUnavailableView(
                        "No Recommendations (Yet)",
                        systemImage: "books.vertical",
                        description: Text("Log a few of your favorite books and I'll find similar reads!")
                    )
                }
                else {
                    ForEach(vm.suggestions) { suggestion in
                        HStack(alignment: .top, spacing: 12) {

                            if let url = suggestion.thumbnailURL {
                                AsyncImage(url: url) { phase in
                                    switch phase {
                                    case .empty:
                                        ProgressView()
                                            .frame(width: 60, height: 90)

                                        
                                    case .success(let image):
                                        image.resizable()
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
                                    .frame(width: 60, height: 89)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Text(suggestion.title)
                                    .font(.headline)
                                Text(suggestion.author)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                
                                Text(suggestion.description)
                                    .font(.caption)
                                    .lineLimit(3)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
                
            }
            .padding()
        }
        
        .navigationTitle("Recommendations For You")
        .task {
            await vm.loadAllRecommendations(using: modelContext)
        }
    }
}





#Preview {
    NavigationStack {
        RecommendationsView()
            .modelContainer(for: Book.self)
    }
}
