//  HomeView.swift

import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack {
            Color(red: 239/255, green: 233/255, blue: 221/255)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

            //logo
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 200)
                    .padding()

                Text("Track the books you've read and discover new ones picked just for you!")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Spacer()

                VStack(spacing: 12) {
                    NavigationLink {
                        LibraryView()
                    } label: {
                        Text("My Library")
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .font(.headline)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.blue)
                    .padding(.horizontal)

                    NavigationLink {
                        RecommendationsView()
                    } label: {
                        Text("Recommendations For You")
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .font(.headline)
                    }
                    .buttonStyle(.bordered)
                    .tint(.blue)
                    .padding(.horizontal)
                }

                Spacer(minLength: 40)
            }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
