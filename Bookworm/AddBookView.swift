//
//  addBookView.swift
//  Bookworm
//
//  Created by Vitor Grangeia on 23/08/25.
//

import SwiftData
import SwiftUI

struct AddBookView: View {
    
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var title = ""
    @State private var author = ""
    @State private var rating = 3
    @State private var genre = "Fantasy"
    @State private var review = ""

    let genres = ["Fantasy", "Horror", "Kids", "Mystery", "Poetry", "Romance", "Thriller"]

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name of book", text: $title)
                    TextField("Author's name", text: $author)
                    
                    Picker("Genre", selection: $genre) {
                        ForEach(genres, id: \.self) {
                            Text($0)
                        }
                    }
                }

                Section("Write a review") {
                    TextEditor(text: $review)
                    RatingView(rating: $rating, label: "Rating:")
                }

                Section {
                    Button("Save") {
                        let newBook = Book(
                            title: title.isEmpty ? "Untitled" : title,
                            author: author.isEmpty ? "Unknown Author" : author,
                            genre: genre,
                            review: review.isEmpty ? "No Review" : review,
                            rating: rating
                        )
                        modelContext.insert(newBook)
                        dismiss()
                    }
                }
            }
            .navigationTitle("Add Book")
        }

    }
}

#Preview {
    AddBookView()
}
