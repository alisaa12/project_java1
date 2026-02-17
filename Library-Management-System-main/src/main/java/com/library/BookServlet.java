package com.library;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.bson.types.ObjectId;
import java.io.IOException;

public class BookServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String username = (String) request.getSession().getAttribute("user");
        
        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = DataStore.getUser(username);
        
        if ("add".equals(action)) {
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String isbn = request.getParameter("isbn");
            String genre = request.getParameter("genre");
            int year = Integer.parseInt(request.getParameter("year"));
            
            Book book = new Book(title, author, isbn, genre, year);
            DataStore.addBook(book);
        } else if ("borrow".equals(action)) {
            String bookId = request.getParameter("bookId");
            Book book = DataStore.getBookById(new ObjectId(bookId));
            if (book != null && book.getAvailableCopies() > 0) {
                DataStore.borrowBook(user.getId(), book.getId(), username, book.getTitle());
            }
        } else if ("return".equals(action)) {
            String bookId = request.getParameter("bookId");
            DataStore.returnBook(new ObjectId(bookId));
        }
        
        response.sendRedirect("dashboard.jsp");
    }
}