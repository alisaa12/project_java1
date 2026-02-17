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
    String user = (String) session.getAttribute("user");
    List<Book> books = DataStore.getBooks();
    request.setAttribute("books", books);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Library Management</title>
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
        .book-image {
            height: 250px;
            object-fit: cover;
            background: #f0f0f0;
        }
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px 0;
            margin-bottom: 40px;
        }
        .stat-card {
            background: white;
            border-left: 4px solid #667eea;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .stat-number {
            font-size: 28px;
            font-weight: bold;
            color: #667eea;
        }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>

    <div class="hero-section">
        <div class="container">
            <h1><i class="bi bi-house-door"></i> Welcome, <%= user %>!</h1>
            <p class="lead">Explore thousands of books in our library</p>
        </div>
    </div>

    <div class="container">
        <!-- Stats Section -->
        <div class="row mb-5">
            <div class="col-md-4">
                <div class="stat-card">
                    <h6 class="text-muted">Total Books</h6>
                    <div class="stat-number"><%= books.size() %></div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <h6 class="text-muted">Available Books</h6>
                    <div class="stat-number"><%= books.stream().filter(b -> b.getAvailableCopies() > 0).count() %></div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <h6 class="text-muted"><a href="history.jsp" class="text-decoration-none">My Borrowings</a></h6>
                    <div class="stat-number"><i class="bi bi-arrow-right"></i></div>
                </div>
            </div>
        </div>

        <!-- Add Book Section -->
        <div class="row mb-5">
            <div class="col-md-6">
                <div class="card border-primary">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0"><i class="bi bi-plus-circle"></i> Add New Book</h5>
                    </div>
                    <div class="card-body">
                        <form action="books" method="post">
                            <input type="hidden" name="action" value="add">
                            <div class="mb-3">
                                <label class="form-label">Title</label>
                                <input type="text" class="form-control" name="title" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Author</label>
                                <input type="text" class="form-control" name="author" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">ISBN</label>
                                <input type="text" class="form-control" name="isbn">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Genre</label>
                                <select class="form-control" name="genre">
                                    <option>Programming</option>
                                    <option>Fiction</option>
                                    <option>Science</option>
                                    <option>History</option>
                                    <option>Other</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Year</label>
                                <input type="number" class="form-control" name="year" value="2024">
                            </div>
                            <button type="submit" class="btn btn-primary w-100">Add Book</button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Quick Search -->
            <div class="col-md-6">
                <div class="card border-success">
                    <div class="card-header bg-success text-white">
                        <h5 class="card-title mb-0"><i class="bi bi-search"></i> Search Books</h5>
                    </div>
                    <div class="card-body">
                        <form action="browse.jsp" method="get">
                            <div class="mb-3">
                                <label class="form-label">Search by title, author, or genre</label>
                                <input type="text" class="form-control" name="q" placeholder="Type something...">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Filter by Genre</label>
                                <select class="form-control" name="genre">
                                    <option value="">All Genres</option>
                                    <option>Programming</option>
                                    <option>Fiction</option>
                                    <option>Science</option>
                                    <option>History</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-success w-100">Search</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Books Grid -->
        <div class="row">
            <div class="col-12">
                <h3 class="mb-4"><i class="bi bi-collection"></i> Book Collection</h3>
            </div>
            <c:forEach items="${books}" var="book" varStatus="status">
                <div class="col-md-3 col-sm-6 mb-4">
                    <div class="card book-card h-100 p-3 d-flex align-items-center justify-content-center">
                        <div class="card-body text-center">
                            <h6 class="card-title mb-0">${book.title}</h6>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-4 mt-5">
        <p>&copy; 2025 Library Management System. All rights reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>