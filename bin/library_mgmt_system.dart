import 'dart:io';
import 'dart:convert';

void main() {
  Library library = Library();

  // load books from the JSON file when the program starts
  library.loadBooks();

  // Adding some books to the library
  if (library.books.isEmpty) {
    library.addBookDirect(
      Book(
        title: "The Great Gatsby",
        author: "F. Scott Fitzgerald",
        isbn: "978-0-7432-7356-5",
        genre: "Fiction",
        year: 1925,
      ),
    );
    library.addBookDirect(
      Book(
        title: "To Kill a Mockingbird",
        author: "Harper Lee",
        isbn: "978-0-06-112008-4",
        genre: "Fiction",
        year: 1960,
      ),
    );
    library.addBookDirect(
      Book(
        title: "1984",
        author: "George Orwell",
        isbn: "978-0-452-28423-4",
        genre: "Dystopian Fiction",
        year: 1948,
      ),
    );
    library.addBookDirect(
      Book(
        title: "Pride and Prejudice",
        author: "Jane Austen",
        isbn: "978-0-14-143951-8",
        genre: "Romance",
        year: 1813,
      ),
    );
    library.addBookDirect(
      Book(
        title: "The Catcher in the Rye",
        author: "J.D. Salinger",
        isbn: "978-0-316-76948-0",
        genre: "Fiction",
        year: 1951,
      ),
    );
    library.addBookDirect(
      Book(
        title: "The Hobbit",
        author: "J.R.R. Tolkein",
        isbn: "978-0-544-00341-5",
        genre: "Fantasy",
        year: 1937,
      ),
    );
    library.addBookDirect(
      Book(
        title: "The Da Vinci Code",
        author: "Dan Brown",
        isbn: "978-0-307-47452-8",
        genre: "Mystery",
        year: 2003,
      ),
    );
    library.addBookDirect(
      Book(
        title: "The Alchemist",
        author: "Paulo Coelho",
        isbn: "978-0-06-231500-7",
        genre: "Fiction",
        year: 1988,
      ),
    );
    library.addBookDirect(
      Book(
        title: "The Lord of the Rings",
        author: "J.R.R. Tolkein",
        isbn: "978-0-544-00341-5",
        genre: "Fantasy",
        year: 1954,
      ),
    );
    library.addBookDirect(
      Book(
        title: "The Chronicles of Narnia",
        author: "C.S. Lewis",
        isbn: "978-0-06-470123-4",
        genre: "Fantasy",
        year: 1950,
      ),
    );
    library.addBookDirect(
      Book(
        title: "The Hunger Games",
        author: "Suzanne Collins",
        isbn: "978-0-439-02352-8",
        genre: "Dystopian Fiction",
        year: 2008,
      ),
    );
  }

  showMenu(library);
}

void showMenu(Library library) {
  print(
    "\n===========================================\n======Welcome to Library Management========\n===========================================\n",
  );

  while (true) {
    print(
      "===========================================\n=========LIBRARY MANAGEMENT SYSTEM=========\n===========================================",
    );
    print("1. Add Book");
    print("2. View All Books");
    print("3. Search Book");
    print("4. Update Book");
    print("5. Delete Book");
    print("6. Borrow Book");
    print("7. Return Book");
    print("8. Library Statistics");
    print("9. Exit");
    print("\n===========================================");
    print("Enter your choice:");

    String choice = stdin.readLineSync()!;

    switch (choice) {
      case "1":
        library.addBook();
      case "2":
        library.displayBooks();

      case "3":
        library.searchBook();

      case "4":
        library.updateBook();

      case "5":
        library.deleteBook();
      case "6":
        library.borrowBook();
      case "7":
        library.returnBook();
      case "8":
        library.libraryStatistics();
      case "9":
        library
            .saveBooks(); // Save the updated list of books to the JSON file before exiting
        print("Exiting the Library Management System. Goodbye!");
        return;
      default:
        continue;
    }
  }
}

class Book {
  String title;
  String author;
  String isbn;
  String genre;
  int year;
  bool isAvailable;
  String borrowedBy;

  Book({
    required this.title,
    required this.author,
    required this.isbn,
    required this.genre,
    required this.year,
    this.isAvailable = true,
    this.borrowedBy = "",
  });

  void displayInfo() {
    print("\n========== Book Details ==========");
    print("Title       : $title");
    print("Author      : $author");
    print("ISBN        : $isbn");
    print("Genre       : $genre");
    print("Year        : $year");
    print("Available   : ${isAvailable ? "Yes" : "No"}");
    print("Borrowed By : ${borrowedBy.isEmpty ? "N/A" : borrowedBy}");
    print("==================================");
  }

  Map<String, dynamic> toJson() {
    return {
      // This method converts the Book object into a JSON-like map representation.
      // It can be useful for serialization or data storage purposes.
      // key : value
      'title': title,
      'author': author,
      'isbn': isbn,
      'genre': genre,
      'year': year,
      'isAvailable': isAvailable,
      'borrowedBy': borrowedBy,
    };
  }

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'],
      author: json['author'],
      isbn: json['isbn'],
      genre: json['genre'],
      year: json['year'],
      isAvailable: json['isAvailable'],
      borrowedBy: json['borrowedBy'],
    );
  }
}

class Library {
  List<Book> books = [];

  void saveBooks() {
    List<Map<String, dynamic>> jsonList = [];

    for (Book book in books) {
      jsonList.add(book.toJson());
    }

    //short hand syntax for the above code
    /// List<Map<String, dynamic>> jsonList = books.map((book) => book.toJson()).toList();

    String jsonString = jsonEncode(jsonList);
    File file = File('books.json');
    file.writeAsStringSync(jsonString);
  }

  void loadBooks() {
    File file = File("books.json");

    // If the file doesn't exist, there's nothing to load.
    if (!file.existsSync()) {
      return;
    }

    // Read the entire file as a String.
    String jsonString = file.readAsStringSync();

    // Convert the JSON string into a Dart List.
    List<dynamic> jsonList = jsonDecode(jsonString);

    // Clear the current list to avoid duplicates.
    books.clear();

    // Convert each Map into a Book object and add it to the list.
    for (var json in jsonList) {
      books.add(Book.fromJson(json));
    }

    print("${books.length} books loaded successfully!");
  }

  void addBook() {
    bool addMore = true;

    print("========= Library Management System =========\n");
    while (addMore) {
      print("Enter Book Title:");
      String title = stdin.readLineSync()!;

      print("Enter Author Name:");
      String author = stdin.readLineSync()!;

      print("Enter ISBN:");
      String isbn = stdin.readLineSync()!;

      print("Enter Genre:");
      String genre = stdin.readLineSync()!;

      print("Enter Publication Year:");
      int year = int.parse(stdin.readLineSync()!.trim());

      Book book = Book(
        title: title,
        author: author,
        isbn: isbn,
        genre: genre,
        year: year,
      );
      books.add(book);
      print("Book '${book.title}' added to the library.");

      saveBooks(); // Save the updated list of books to the JSON file

      print("\nDo you want to add another book? (y/n):");
      String option = stdin.readLineSync()!.trim();

      if (option == "n") {
        addMore = false;
        print("Thank you for using the Library Management System!");
      }
    }
  }

  void addBookDirect(Book book) {
    books.add(book);
  }

  void displayBooks() {
    if (books.isEmpty) {
      print("No books available in the library.");
      return;
    }
    print("\n========== Library Books ==========");
    for (var book in books) {
      book.displayInfo();
    }
  }

  void searchBookByTitle(String title) {
    var foundBooks = books
        .where((book) => book.title.toLowerCase() == title.toLowerCase())
        .toList();
    if (foundBooks.isEmpty) {
      print("No book found with the title '$title'.");
      return;
    }
    print("\nFound ${foundBooks.length} book(s) with the title '$title':");
    for (var book in foundBooks) {
      book.displayInfo();
    }
  }

  void searchBookByAuthor(String author) {
    var foundBooks = books
        .where((book) => book.author.toLowerCase() == author.toLowerCase())
        .toList();
    if (foundBooks.isEmpty) {
      print("No book found by the author '$author'.");
      return;
    }
    print("\nFound ${foundBooks.length} book(s) by the author '$author':");
    for (var book in foundBooks) {
      book.displayInfo();
    }
  }

  void searchBookByGenre(String genre) {
    var foundBooks = books
        .where((book) => book.genre.toLowerCase() == genre.toLowerCase())
        .toList();
    if (foundBooks.isEmpty) {
      print("No book found in the genre '$genre'.");
      return;
    }
    print("\nFound ${foundBooks.length} book(s) in the genre '$genre':");
    for (var book in foundBooks) {
      book.displayInfo();
    }
  }

  void searchBookByYear(int year) {
    var foundBooks = books.where((book) => book.year == year).toList();
    if (foundBooks.isEmpty) {
      print("No book found published in the year '$year'.");
      return;
    }
    print(
      "\nFound ${foundBooks.length} book(s) published in the year '$year':",
    );
    for (var book in foundBooks) {
      book.displayInfo();
    }
  }

  void searchBook() {
    print("Please Choose Search filter");

    print("1. Search by Title");
    print("2. Search by Author");
    print("3. Search by Genre");
    print("4. Search by Year");
    String filter = stdin.readLineSync()!.trim();

    switch (filter) {
      case "1":
        print("Enter the title to search for:");
        String title = stdin.readLineSync()!.trim();
        searchBookByTitle(title);
        break;
      case "2":
        print("Enter the author to search for:");
        String author = stdin.readLineSync()!.trim();
        searchBookByAuthor(author);
        break;
      case "3":
        print("Enter the genre to search for:");
        String genre = stdin.readLineSync()!;
        searchBookByGenre(genre);
        break;
      case "4":
        print("Enter the year to search for:");
        int year = int.parse(stdin.readLineSync()!.trim());
        searchBookByYear(year);
        break;
      default:
        print("Invalid filter option.");
    }
  }

  void updateBook() {
    print("\n========== Update Book ==========");
    print("Enter ISBN of the book to update:");
    String isbn = stdin.readLineSync()!.trim();

    for (Book book in books) {
      if (isbn == book.isbn) {
        book.displayInfo();

        print("Enter new title:");
        String title = stdin.readLineSync()!.trim();
        book.title = title.isNotEmpty ? title : book.title;

        print("Enter new author:");
        String author = stdin.readLineSync()!.trim();
        book.author = author.isNotEmpty ? author : book.author;

        print("Enter new genre:");
        String genre = stdin.readLineSync()!.trim();
        book.genre = genre.isNotEmpty ? genre : book.genre;

        print("Enter new publication year:");
        int year = int.parse(stdin.readLineSync()!.trim());
        book.year = year.isNaN ? book.year : year;

        ///even more short hand given by ChatGPT, i'm not sure if this is the best way to do it, but it works

        // String keepOldIfEmpty(String oldValue, String newValue) {
        //   return newValue.trim().isEmpty ? oldValue : newValue.trim();
        // }

        // book.title = keepOldIfEmpty(book.title, stdin.readLineSync()!);
        // book.author = keepOldIfEmpty(book.author, stdin.readLineSync()!);
        // book.genre = keepOldIfEmpty(book.genre, stdin.readLineSync()!);

        print("Book details updated successfully.");
        saveBooks(); // Save the updated list of books to the JSON file
        return;
      }
    }
    print("Book not found !!");
  }

  void deleteBook() {
    print("Enter ISBN of the book you want to delete:");
    String isbn = stdin.readLineSync()!.trim();

    for (Book book in books) {
      if (isbn == book.isbn) {
        print("Book Found!");

        book.displayInfo();

        print("Are you sure you want to delete this book? (Y/N):");

        while (true) {
          String confirmation = stdin.readLineSync()!.trim();
          // Ask for confirmation

          if (confirmation.toLowerCase() == "y") {
            // Delete book

            books.removeWhere((book) => book.isbn == isbn);
            print("Book ${book.title} deleted successfully.");

            saveBooks(); // Save the updated list of books to the JSON file
            return;
          } else if (confirmation.toLowerCase() == "n") {
            // Cancel deletion

            print("Book deletion canceled.");
            return;
          } else {
            print("Invalid input! Please enter Y or N.");
          }
        }
      }
    }
    print("No book found with the given ISBN.");
  }

  void borrowBook() {
    print("\n========== Borrow Book ==========");
    print("Enter ISBN of the book to borrow:");
    String isbn = stdin.readLineSync()!.trim();

    for (Book book in books) {
      if (book.isbn == isbn) {
        // Remaining logic goes here

        if (!book.isAvailable) {
          print("This book is already borrowed.");
          print("Borrowed By: ${book.borrowedBy}\n");
          return;
        }

        print("Enter borrower's name:");
        String borrower = stdin.readLineSync()!.trim();

        book.isAvailable = false;
        book.borrowedBy = borrower;

        print("\nBook borrowed successfully!");
        print("Book: ${book.title}");
        print("Borrowed By: ${book.borrowedBy}\n");

        saveBooks(); // Save the updated list of books to the JSON file

        return;
      }
    }

    print("Book not found.");
  }

  void returnBook() {
    print("Enter ISBN of the book to return:");

    String isbn = stdin.readLineSync()!.trim();

    for (Book book in books) {
      if (book.isbn == isbn) {
        if (book.isAvailable) {
          print("This book has not been borrowed.");
          return;
        }
        if (book.isAvailable == false) {
          print("Book is currently borrowed by: ${book.borrowedBy}");
        }
        print("\nAre you sure you want to return this book? (Y/N):");

        while (book.isAvailable == false) {
          String confirmation = stdin.readLineSync()!.trim();

          if (confirmation.toLowerCase() == "y") {
            book.isAvailable = true;
            book.borrowedBy = "";

            print("\nBook ${book.title} returned successfully!");
            saveBooks(); // Save the updated list of books to the JSON file
            return;
          }
          if (confirmation.toLowerCase() == "n") {
            print("Book return canceled.");
            return;
          } else {
            print("Invalid input! Please enter Y or N.");
          }
        }
      }
    }
    print("Book not found.");
  }

  void libraryStatistics() {
    print("\n========== Library Statistics ==========");
    print("Total number of books: ${books.length}");
    print("Available books: ${books.where((book) => book.isAvailable).length}");
    print("Borrowed books: ${books.where((book) => !book.isAvailable).length}");
  }
}
