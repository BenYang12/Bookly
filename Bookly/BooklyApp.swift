//  BooklyApp.swift

import SwiftUI
import SwiftData

@main
struct BooklyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Book.self)
    }
}
