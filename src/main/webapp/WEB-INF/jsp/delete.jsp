<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>🗑️ Delete Ticket</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body style="background: linear-gradient(135deg, #ff9a9e, #fecfef); font-family: 'Segoe UI', sans-serif;">

<div class="container py-5">
    <h2 class="text-center text-dark mb-4">🗑️ Delete Your Ticket</h2>

    <!-- ✅ Success Message -->
    <c:if test="${not empty param.token}">
        <div class="alert alert-success text-center">
            ✅ Ticket deleted successfully! Token: <strong>${param.token}</strong>
        </div>
    </c:if>

    <!-- ⚠️ Error Message -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger text-center">${error}</div>
    </c:if>

    <!-- 🔽 Ticket Selection Dropdown -->
    <form method="get" action="getDeleteTicketForm">
        <div class="mb-4">
            <label for="token" class="form-label">🎫 Select Ticket</label>
            <select name="token" class="form-select" onchange="this.form.submit()">
                <option value="">-- Choose a Ticket --</option>
                <c:forEach var="ticket" items="${userTickets}">
                    <c:choose>
                        <c:when test="${param.token == ticket.token}">
                            <option value="${ticket.token}" selected>
                                ${ticket.subject} (${ticket.status})
                            </option>
                        </c:when>
                        <c:otherwise>
                            <option value="${ticket.token}">
                                ${ticket.subject} (${ticket.status})
                            </option>
                        </c:otherwise>
                    </c:choose>
                </c:forEach>
            </select>
        </div>
    </form>

    <!-- 🧠 Find selected ticket -->
    <c:set var="selectedTicket" value="" />
    <c:forEach var="ticket" items="${userTickets}">
        <c:if test="${param.token == ticket.token}">
            <c:set var="selectedTicket" value="${ticket}" />
        </c:if>
    </c:forEach>

    <!-- 🗑️ Delete Confirmation Form -->
    <c:if test="${not empty selectedTicket}">
        <form action="deleteTicketForm" method="post" class="bg-white p-4 rounded shadow-sm">
            <input type="hidden" name="token" value="${selectedTicket.token}" />
            <input type="hidden" name="email" value="${selectedTicket.email}" />

            <div class="mb-3">
                <label class="form-label">📧 Email</label>
                <input type="text" class="form-control" value="${selectedTicket.email}" readonly />
            </div>

            <div class="mb-3">
                <label class="form-label">🎯 Subject</label>
                <input type="text" class="form-control" value="${selectedTicket.subject}" readonly />
            </div>

            <div class="mb-3">
                <label class="form-label">📝 Description</label>
                <textarea class="form-control" rows="4" readonly>${selectedTicket.description}</textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">🚦 Priority</label>
                <input type="text" class="form-control" value="${selectedTicket.priority}" readonly />
            </div>

            <div class="mb-3">
                <label class="form-label">🗂️ Category</label>
                <input type="text" class="form-control" value="${selectedTicket.category}" readonly />
            </div>

            <div class="mb-3">
                <label class="form-label">📞 Contact Method</label>
                <input type="text" class="form-control" value="${selectedTicket.contactMethod}" readonly />
            </div>

            <div class="mb-3">
                <label class="form-label">📌 Status</label>
                <input type="text" class="form-control" value="${selectedTicket.status}" readonly />
            </div>

            <div class="alert alert-warning text-center">
                ⚠️ Are you sure you want to delete this ticket? This action cannot be undone.
            </div>

            <button type="submit" class="btn btn-danger w-100">🗑️ Delete Ticket</button>
        </form>
    </c:if>

</div>

</body>
</html>