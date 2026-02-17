package com.library;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;
import org.bson.types.ObjectId;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class DataStore {
    private static MongoDatabase database;
    private static MongoCollection<Document> usersCollection;
    private static MongoCollection<Document> booksCollection;
    private static MongoCollection<Document> transactionsCollection;

    static {
        database = MongoConnection.getDatabase();
        usersCollection = database.getCollection("users");
        booksCollection = database.getCollection("books");
        transactionsCollection = database.getCollection("transactions");
        initializeDefaultBooks();
    }

    private static void initializeDefaultBooks() {
        if (booksCollection.countDocuments() == 0) {
            addBook(new Book("Effective Java", "Joshua Bloch", "978-0134685991", "Programming", 2018));
            addBook(new Book("Clean Code", "Robert C. Martin", "978-0132350884", "Programming", 2008));
            addBook(new Book("Design Patterns", "Gang of Four", "978-0201633610", "Programming", 1994));
            addBook(new Book("The Pragmatic Programmer", "David Thomas", "978-0201616224", "Programming", 1999));
            addBook(new Book("1984", "George Orwell", "978-0451524935", "Fiction", 1949));
        }
    }

    // User operations
    public static void addUser(User user) {
        Document doc = new Document()
                .append("username", user.getUsername())
                .append("password", user.getPassword())
                .append("createdDate", LocalDate.now().toString());
        usersCollection.insertOne(doc);
    }

    public static User getUser(String username) {
        Document doc = usersCollection.find(new Document("username", username)).first();
        if (doc != null) {
            User user = new User(doc.getString("username"), doc.getString("password"));
            user.setId(doc.getObjectId("_id"));
            return user;
        }
        return null;
    }

    // Book operations
    public static void addBook(Book book) {
        Document doc = new Document()
                .append("title", book.getTitle())
                .append("author", book.getAuthor())
                .append("isbn", book.getIsbn())
                .append("genre", book.getGenre())
                .append("year", book.getYear())
                .append("rating", book.getRating())
                .append("totalCopies", book.getTotalCopies())
                .append("availableCopies", book.getAvailableCopies())
                .append("description", book.getDescription())
                .append("imageUrl", book.getImageUrl());
        booksCollection.insertOne(doc);
    }

    public static List<Book> getBooks() {
        List<Book> books = new ArrayList<>();
        for (Document doc : booksCollection.find()) {
            Book book = documentToBook(doc);
            books.add(book);
        }
        return books;
    }

    public static Book getBookById(ObjectId id) {
        Document doc = booksCollection.find(new Document("_id", id)).first();
        return doc != null ? documentToBook(doc) : null;
    }

    public static List<Book> searchBooks(String query) {
        List<Book> results = new ArrayList<>();
        String lower = query.toLowerCase();
        for (Document doc : booksCollection.find()) {
            String title = doc.getString("title");
            String author = doc.getString("author");
            String genre = doc.getString("genre");
            if ((title != null && title.toLowerCase().contains(lower)) ||
                (author != null && author.toLowerCase().contains(lower)) ||
                (genre != null && genre.toLowerCase().contains(lower))) {
                results.add(documentToBook(doc));
            }
        }
        return results;
    }

    public static List<Book> getBooksByGenre(String genre) {
        List<Book> results = new ArrayList<>();
        for (Document doc : booksCollection.find(new Document("genre", genre))) {
            results.add(documentToBook(doc));
        }
        return results;
    }

    // Transaction operations
    public static void borrowBook(ObjectId userId, ObjectId bookId, String username, String bookTitle) {
        BorrowTransaction transaction = new BorrowTransaction(userId, bookId, username, bookTitle);
        Document doc = new Document()
                .append("userId", transaction.getUserId())
                .append("bookId", transaction.getBookId())
                .append("username", transaction.getUsername())
                .append("bookTitle", transaction.getBookTitle())
                .append("borrowDate", transaction.getBorrowDate().toString())
                .append("dueDate", transaction.getDueDate().toString())
                .append("status", transaction.getStatus());
        transactionsCollection.insertOne(doc);

        decreaseAvailableCopies(bookId);
    }

    public static void returnBook(ObjectId bookId) {
        Document filter = new Document("bookId", bookId).append("status", "borrowed");
        Document update = new Document("$set", new Document()
                .append("status", "returned")
                .append("returnDate", LocalDate.now().toString()));
        transactionsCollection.updateMany(filter, update);

        increaseAvailableCopies(bookId);
    }

    public static List<BorrowTransaction> getUserTransactions(ObjectId userId) {
        List<BorrowTransaction> transactions = new ArrayList<>();
        for (Document doc : transactionsCollection.find(new Document("userId", userId))) {
            transactions.add(documentToTransaction(doc));
        }
        return transactions;
    }

    // Helper methods
    private static Book documentToBook(Document doc) {
        Book book = new Book();
        book.setId(doc.getObjectId("_id"));
        book.setTitle(doc.getString("title"));
        book.setAuthor(doc.getString("author"));
        book.setIsbn(doc.getString("isbn"));
        book.setGenre(doc.getString("genre"));
        Integer year = doc.getInteger("year");
        book.setYear(year != null ? year : 0);
        Double rating = doc.getDouble("rating");
        book.setRating(rating != null ? rating : 0.0);
        Integer totalCopies = doc.getInteger("totalCopies");
        book.setTotalCopies(totalCopies != null ? totalCopies : 1);
        Integer availableCopies = doc.getInteger("availableCopies");
        book.setAvailableCopies(availableCopies != null ? availableCopies : (totalCopies != null ? totalCopies : 1));
        book.setDescription(doc.getString("description"));
        book.setImageUrl(doc.getString("imageUrl"));
        return book;
    }

    private static BorrowTransaction documentToTransaction(Document doc) {
        BorrowTransaction transaction = new BorrowTransaction();
        transaction.setId(doc.getObjectId("_id"));
        transaction.setUserId(doc.getObjectId("userId"));
        transaction.setBookId(doc.getObjectId("bookId"));
        transaction.setUsername(doc.getString("username"));
        transaction.setBookTitle(doc.getString("bookTitle"));
        transaction.setBorrowDate(LocalDate.parse(doc.getString("borrowDate")));
        transaction.setDueDate(LocalDate.parse(doc.getString("dueDate")));
        String returnDate = doc.getString("returnDate");
        if (returnDate != null) {
            transaction.setReturnDate(LocalDate.parse(returnDate));
        }
        transaction.setStatus(doc.getString("status"));
        return transaction;
    }

    private static void decreaseAvailableCopies(ObjectId bookId) {
        Document filter = new Document("_id", bookId);
        Document update = new Document("$inc", new Document("availableCopies", -1));
        booksCollection.updateOne(filter, update);
    }

    private static void increaseAvailableCopies(ObjectId bookId) {
        Document filter = new Document("_id", bookId);
        Document update = new Document("$inc", new Document("availableCopies", 1));
        booksCollection.updateOne(filter, update);
    }
}
