<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.library.DataStore" %>
<%@ page import="com.library.Book" %>
<%@ page import="org.bson.types.ObjectId" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String bookId = request.getParameter("id");
    Book book = null;
    if (bookId != null) {
        book = DataStore.getBookById(new ObjectId(bookId));
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= book != null ? book.getTitle() : "Book Detail" %> - Library Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>
    <%@ include file="header.jsp" %>

    <div class="container mt-5">
        <% if (book != null) { %>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="dashboard.jsp">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="browse.jsp">Books</a></li>
                    <li class="breadcrumb-item active"><%= book.getTitle() %></li>
                </ol>
            </nav>

            <div class="row">
                <div class="col-md-4">
                    <img src="<%= book.getImageUrl() %>" class="img-fluid rounded shadow" alt="<%= book.getTitle() %>">
                </div>
                <div class="col-md-8">
                    <h1><%= book.getTitle() %></h1>
                    <h5 class="text-muted">by <%= book.getAuthor() %></h5>
                    <hr>
                    
                    <div class="row mb-4">
                        <div class="col-md-6">
                            <p><strong>ISBN:</strong> <%= book.getIsbn() %></p>
                            <p><strong>Genre:</strong> <span class="badge bg-info"><%= book.getGenre() %></span></p>
                            <p><strong>Year:</strong> <%= book.getYear() %></p>
                        </div>
                        <div class="col-md-6">
                            <p><strong>Rating:</strong> 
                                <% for (int i = 0; i < (int)book.getRating(); i++) { %>
                                    <i class="bi bi-star-fill text-warning"></i>
                                <% } %>
                                <%= book.getRating() %>
                            </p>
                            <p><strong>Available Copies:</strong> <%= book.getAvailableCopies() %> / <%= book.getTotalCopies() %></p>
                        </div>
                    </div>

                    <div class="card mb-4">
                        <div class="card-header bg-light">
                            <h5 class="card-title mb-0">Description</h5>
                        </div>
                        <div class="card-body">
                            <p><%= book.getDescription().isEmpty() ? "No description available." : book.getDescription() %></p>
                        </div>
                    </div>

                    <div class="d-grid gap-2">
                        <% if (book.getAvailableCopies() > 0) { %>
                            <form action="books" method="post">
                                <input type="hidden" name="action" value="borrow">
                                <input type="hidden" name="bookId" value="<%= book.getId().toString() %>">
                                <button type="submit" class="btn btn-primary btn-lg">
                                    <i class="bi bi-book"></i> Borrow This Book
                                </button>
                            </form>
                        <% } else { %>
                            <button class="btn btn-secondary btn-lg" disabled>
                                <i class="bi bi-x-circle"></i> Unavailable
                            </button>
                        <% } %>
                        <a href="browse.jsp" class="btn btn-outline-secondary">Back to Browse</a>
                    </div>
                </div>
            </div>
        <% } else { %>
            <div class="alert alert-warning">
                <i class="bi bi-exclamation-triangle"></i> Book not found.
                <a href="browse.jsp" class="alert-link">Go back to browse</a>
            </div>
        <% } %>
    </div>

    <footer class="bg-dark text-white text-center py-4 mt-5">
        <p>&copy; 2025 Library Management System. All rights reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
