<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>✏️ Update Ticket</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body style="background: linear-gradient(135deg, #d4fc79, #96e6a1); font-family: 'Segoe UI', sans-serif;">

<div class="container py-5">
    <h2 class="text-center text-dark mb-4">✏️ Update Your Ticket</h2>

    <!-- ✅ Success Message -->
    <c:if test="${not empty param.token}">
        <div class="alert alert-success text-center">
            ✅ Ticket updated successfully! Token: <strong>${param.token}</strong>
        </div>
    </c:if>

    <!-- ⚠️ Error Message -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger text-center">${error}</div>
    </c:if>

    <!-- 🔽 Ticket Selection Dropdown -->
    <form method="get" action="getUpdateTicketForm">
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

    <!-- 📝 Update Form (only for selected ticket) -->
    <c:if test="${not empty selectedTicket}">
        <form action="updateTicketForm" method="post" class="bg-white p-4 rounded shadow-sm">
            <input type="hidden" name="token" value="${selectedTicket.token}" />
            <input type="hidden" name="email" value="${selectedTicket.email}" />

            <div class="mb-3">
                <label class="form-label">📧 Email</label>
                <input type="text" class="form-control" value="${selectedTicket.email}" readonly />
            </div>

            <div class="mb-3">
                <label class="form-label">🎯 Subject</label>
                <input type="text" name="subject" class="form-control" value="${selectedTicket.subject}" required />
            </div>

            <div class="mb-3">
                <label class="form-label">📝 Description</label>
                <textarea name="description" class="form-control" rows="4" required>${selectedTicket.description}</textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">🚦 Priority</label>
                <select name="priority" class="form-select" required>
                    <option value="LOW" ${selectedTicket.priority == 'LOW' ? 'selected' : ''}>🟢 Low</option>
                    <option value="MEDIUM" ${selectedTicket.priority == 'MEDIUM' ? 'selected' : ''}>🟡 Medium</option>
                    <option value="HIGH" ${selectedTicket.priority == 'HIGH' ? 'selected' : ''}>🔴 High</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">🗂️ Category</label>
                <select name="category" class="form-select" required>
                    <option value="TECHNICAL" ${selectedTicket.category == 'TECHNICAL' ? 'selected' : ''}>💻 Technical</option>
                    <option value="BILLING" ${selectedTicket.category == 'BILLING' ? 'selected' : ''}>💰 Billing</option>
                    <option value="FEEDBACK" ${selectedTicket.category == 'FEEDBACK' ? 'selected' : ''}>💬 Feedback</option>
                    <option value="OTHER" ${selectedTicket.category == 'OTHER' ? 'selected' : ''}>📁 Other</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">📞 Contact Method</label>
                <select name="contactMethod" class="form-select" required>
                    <option value="EMAIL" ${selectedTicket.contactMethod == 'EMAIL' ? 'selected' : ''}>📧 Email</option>
                    <option value="PHONE" ${selectedTicket.contactMethod == 'PHONE' ? 'selected' : ''}>📱 Phone</option>
                    <option value="CHAT" ${selectedTicket.contactMethod == 'CHAT' ? 'selected' : ''}>💬 Chat</option>
                </select>
            </div>

            <!-- 📌 Status Dropdown -->
            <div class="mb-3">
                <label class="form-label">📌 Status</label>
                <select name="status" class="form-select" required>
                    <option value="OPEN" ${selectedTicket.status == 'OPEN' ? 'selected' : ''}>🟢 Open</option>
                    <option value="CLOSED" ${selectedTicket.status == 'CLOSED' ? 'selected' : ''}>🔒 Closed</option>
                </select>
            </div>

            <button type="submit" class="btn btn-success w-100">💾 Update Ticket</button>
        </form>
    </c:if>

</div>

</body>
</html>