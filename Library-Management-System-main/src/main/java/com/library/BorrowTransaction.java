package com.library;

import org.bson.types.ObjectId;
import java.time.LocalDate;

public class BorrowTransaction {
    private ObjectId id;
    private ObjectId userId;
    private ObjectId bookId;
    private String username;
    private String bookTitle;
    private LocalDate borrowDate;
    private LocalDate dueDate;
    private LocalDate returnDate;
    private String status; // "borrowed", "returned", "overdue"

    public BorrowTransaction() {}

    public BorrowTransaction(ObjectId userId, ObjectId bookId, String username, String bookTitle) {
        this.userId = userId;
        this.bookId = bookId;
        this.username = username;
        this.bookTitle = bookTitle;
        this.borrowDate = LocalDate.now();
        this.dueDate = LocalDate.now().plusDays(14);
        this.status = "borrowed";
    }

    // Getters and Setters
    public ObjectId getId() { return id; }
    public void setId(ObjectId id) { this.id = id; }

    public ObjectId getUserId() { return userId; }
    public void setUserId(ObjectId userId) { this.userId = userId; }

    public ObjectId getBookId() { return bookId; }
    public void setBookId(ObjectId bookId) { this.bookId = bookId; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getBookTitle() { return bookTitle; }
    public void setBookTitle(String bookTitle) { this.bookTitle = bookTitle; }

    public LocalDate getBorrowDate() { return borrowDate; }
    public void setBorrowDate(LocalDate borrowDate) { this.borrowDate = borrowDate; }

    public LocalDate getDueDate() { return dueDate; }
    public void setDueDate(LocalDate dueDate) { this.dueDate = dueDate; }

    public LocalDate getReturnDate() { return returnDate; }
    public void setReturnDate(LocalDate returnDate) { this.returnDate = returnDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public boolean isOverdue() {
        return "borrowed".equals(status) && LocalDate.now().isAfter(dueDate);
    }
}
