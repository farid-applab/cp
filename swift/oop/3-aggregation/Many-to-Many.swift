// Aggregation is a special form of association with a whole-part relationship where the child can exist independently of the parent.
// Aggregation is “has a” relationship.


// In a many-to-many relationship between Books and Libraries, each:
// Library can hold many Books, and each Book can be available in multiple Libraries.

import Foundation

// Book class
class Book {
    var title: String
    var author: String
    var libraries: [Library] = []

    init(title: String, author: String) {
        self.title = title
        self.author = author
    }

    func addLibrary(_ library: Library) {
        libraries.append(library)
    }
}

// Library class
class Library {
    var name: String
    var books: [Book] = []

    init(name: String) {
        self.name = name
    }

    func addBook(_ book: Book) {
        books.append(book)
        book.addLibrary(self) // Maintain bidirectional relationship
    }
}

// Example usage
let book1: Book = Book(title: "1984", author: "George Orwell")
let book2: Book = Book(title: "Brave New World", author: "Aldous Huxley")

let library1: Library = Library(name: "City Library")
let library2: Library = Library(name: "Community Library")

library1.addBook(book1)
library1.addBook(book2)
library2.addBook(book1) // book1 exists in both libraries

// Print libraries that have "1984"
print("'\(book1.title)' is available in:")
for lib: Library in book1.libraries {
    print("- \(lib.name)")
}

// Print books in "City Library"
print("\nBooks in \(library1.name):")
for book: Book in library1.books {
    print("- \(book.title) by \(book.author)")
}
