<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.library.DataStore" %>
<%@ page import="com.library.BorrowTransaction" %>
<%@ page import="com.library.User" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String username = (String) session.getAttribute("user");
    User user = DataStore.getUser(username);
    List<BorrowTransaction> transactions = user != null ? DataStore.getUserTransactions(user.getId()) : new java.util.ArrayList<>();
    request.setAttribute("transactions", transactions);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Borrowing History - Library Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>
    <%@ include file="header.jsp" %>

    <div class="container mt-5">
        <h2 class="mb-4"><i class="bi bi-clock-history"></i> Borrowing History</h2>
        <hr>

        <% 
            long borrowed = transactions.stream().filter(t -> "borrowed".equals(t.getStatus())).count();
            long overdue = transactions.stream().filter(t -> t.isOverdue()).count();
            long returned = transactions.stream().filter(t -> "returned".equals(t.getStatus())).count();
        %>

        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Currently Borrowed</h5>
                        <p class="display-6"><%= borrowed %></p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Overdue Books</h5>
                        <p class="display-6 text-danger"><%= overdue %></p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Returned</h5>
                        <p class="display-6"><%= returned %></p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Total Transactions</h5>
                        <p class="display-6"><%= transactions.size() %></p>
                    </div>
                </div>
            </div>
        </div>

        <% if (transactions.isEmpty()) { %>
            <div class="alert alert-info">
                <i class="bi bi-info-circle"></i> You haven't borrowed any books yet.
                <a href="browse.jsp" class="alert-link">Browse books</a>
            </div>
        <% } else { %>
            <div class="table-responsive">
                <table class="table table-striped table-hover">
                    <thead class="table-dark">
                        <tr>
                            <th>Book Title</th>
                            <th>Borrow Date</th>
                            <th>Due Date</th>
                            <th>Return Date</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${transactions}" var="trans">
                            <tr>
                                <td><strong>${trans.bookTitle}</strong></td>
                                <td>${trans.borrowDate}</td>
                                <td>
                                    ${trans.dueDate}
                                    <c:if test="${trans.status == 'borrowed' && trans.overdue}">
                                        <span class="badge bg-danger">Overdue</span>
                                    </c:if>
                                </td>
                                <td>${trans.returnDate != null ? trans.returnDate : '-'}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${trans.status == 'borrowed'}">
                                            <span class="badge bg-info">Borrowed</span>
                                        </c:when>
                                        <c:when test="${trans.status == 'returned'}">
                                            <span class="badge bg-success">Returned</span>
                                        </c:when>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:if test="${trans.status == 'borrowed'}">
                                        <form action="books" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="return">
                                            <input type="hidden" name="bookId" value="${trans.bookId}">
                                            <button type="submit" class="btn btn-sm btn-warning">Return</button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        <% } %>
    </div>

    <footer class="bg-dark text-white text-center py-4 mt-5">
        <p>&copy; 2025 Library Management System. All rights reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
