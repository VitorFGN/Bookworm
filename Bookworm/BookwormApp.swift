//
//  BookwormApp.swift
//  Bookworm
//
//  Created by Vitor Grangeia on 21/08/25.
//

import SwiftData
import SwiftUI

@main
struct BookwormApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Book.self)
    }
}
