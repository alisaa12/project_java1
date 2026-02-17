<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.library.DataStore" %>
<%@ page import="com.library.Book" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String query = request.getParameter("q");
    String genre = request.getParameter("genre");
    List<Book> books;
    
    if (query != null && !query.isEmpty()) {
        books = DataStore.searchBooks(query);
    } else if (genre != null && !genre.isEmpty()) {
        books = DataStore.getBooksByGenre(genre);
    } else {
        books = DataStore.getBooks();
    }
    request.setAttribute("books", books);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Books - Library Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .book-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 12px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.2);
        }
        .book-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 24px rgba(102, 126, 234, 0.4);
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }
        .book-card .card-title {
            font-size: 16px;
            font-weight: 600;
            text-shadow: 0 2px 4px rgba(0,0,0,0.2);
            letter-spacing: 0.5px;
        }
        .book-card .badge {
            background-color: rgba(255, 255, 255, 0.2) !important;
            border: 1px solid rgba(255, 255, 255, 0.4);
        }
        .book-image {
            height: 250px;
            object-fit: cover;
            background: #f0f0f0;
            display: none;
        }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>

    <div class="container mt-5">
        <div class="row mb-4">
            <div class="col-md-12">
                <h2><i class="bi bi-book"></i> Browse Books</h2>
                <hr>
            </div>
        </div>

        <!-- Search & Filter -->
        <div class="row mb-4">
            <div class="col-md-8">
                <form action="browse.jsp" method="get" class="d-flex gap-2">
                    <input type="text" name="q" class="form-control" placeholder="Search by title, author..." value="<%= query != null ? query : "" %>">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-search"></i> Search
                    </button>
                </form>
            </div>
            <div class="col-md-4">
                <select class="form-select" onchange="filterByGenre(this.value)">
                    <option value="">All Genres</option>
                    <option value="Programming">Programming</option>
                    <option value="Fiction">Fiction</option>
                    <option value="Science">Science</option>
                    <option value="History">History</option>
                </select>
            </div>
        </div>

        <!-- Results Count -->
        <div class="row mb-3">
            <div class="col-12">
                <p class="text-muted">Found <strong><%= books.size() %></strong> book(s)</p>
            </div>
        </div>

        <!-- Books Grid -->
        <div class="row">
            <c:forEach items="${books}" var="book">
                <div class="col-md-3 col-sm-6 mb-4">
                    <div class="card book-card h-100 p-3 d-flex flex-column justify-content-between">
                        <div class="card-body text-center flex-grow-1 d-flex flex-column justify-content-center">
                            <h6 class="card-title mb-2">${book.title}</h6>
                            <p class="card-text small mb-2" style="color: rgba(255,255,255,0.9);">${book.author}</p>
                            <div class="mb-2">
                                <small class="badge">${book.genre}</small>
                                <small class="badge">${book.year}</small>
                            </div>
                            <p class="card-text small mb-2">
                                <i class="bi bi-star-fill"></i> ${book.rating}
                            </p>
                            <p class="card-text small mb-3">
                                Available: <strong>${book.availableCopies}/${book.totalCopies}</strong>
                            </p>
                        </div>
                        <div class="d-grid gap-2">
                            <c:if test="${book.availableCopies > 0}">
                                <form action="books" method="post" style="display: inline;">
                                    <input type="hidden" name="action" value="borrow">
                                    <input type="hidden" name="bookId" value="${book.id}">
                                    <button type="submit" class="btn btn-sm btn-light text-dark">
                                        <i class="bi bi-book"></i> Borrow
                                    </button>
                                </form>
                            </c:if>
                            <c:if test="${book.availableCopies <= 0}">
                                <button type="button" class="btn btn-sm btn-secondary" disabled>
                                    Unavailable
                                </button>
                            </c:if>
                            <a href="book-detail.jsp?id=${book.id}" class="btn btn-sm btn-outline-light">
                                <i class="bi bi-info-circle"></i> Details
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <c:if test="${books.size() == 0}">
            <div class="alert alert-info" role="alert">
                <i class="bi bi-info-circle"></i> No books found. Try a different search.
            </div>
        </c:if>
    </div>

    <footer class="bg-dark text-white text-center py-4 mt-5">
        <p>&copy; 2025 Library Management System. All rights reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function filterByGenre(genre) {
            if (genre) {
                window.location.href = "browse.jsp?genre=" + encodeURIComponent(genre);
            } else {
                window.location.href = "browse.jsp";
            }
        }
    </script>
</body>
</html>
